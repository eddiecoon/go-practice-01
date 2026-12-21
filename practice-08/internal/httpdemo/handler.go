package httpdemo

import (
	"encoding/json"
	"errors"
	"io"
	"mime"
	"net/http"
)

type createTaskRequest struct {
	Title    string `json:"title"`
	Priority int    `json:"priority"`
}

// TODO: реализуйте GET /tasks и POST /tasks по методичке.
func NewHandler(store *Store) http.Handler {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /health", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json; charset=utf-8")
		w.WriteHeader(http.StatusOK)
		_, _ = w.Write([]byte(`{"status":"ok"}`))
	})
	mux.HandleFunc("GET /tasks", func(w http.ResponseWriter, r *http.Request) {
		tasks := store.List()

		w.Header().Set("Content-Type", "application/json; charset=utf-8")
		w.WriteHeader(http.StatusOK)

		json.NewEncoder(w).Encode(tasks)
	})
	mux.HandleFunc("POST /tasks", func(w http.ResponseWriter, r *http.Request) {
		mediaType, _, err := mime.ParseMediaType(
			r.Header.Get("Content-Type"),
		)

		if err != nil || mediaType != "application/json" {
			http.Error(w, "Ожидается application/json", http.StatusUnsupportedMediaType)
			return
		}

		r.Body = http.MaxBytesReader(w, r.Body, 1<<20)

		var input createTaskRequest

		decoder := json.NewDecoder(r.Body)
		decoder.DisallowUnknownFields()

		if err := decoder.Decode(&input); err != nil {
			var maxErr *http.MaxBytesError

			if errors.As(err, &maxErr) {
				http.Error(w, "Слишком большой запрос", http.StatusRequestEntityTooLarge)
			} else {
				http.Error(w, "Некорректный JSON", http.StatusBadRequest)
			}

			return
		}

		var extra json.RawMessage

		if err := decoder.Decode(&extra); err != io.EOF {
			var maxErr *http.MaxBytesError

			if errors.As(err, &maxErr) {
				http.Error(w, "Слишком большой запрос", http.StatusRequestEntityTooLarge)
			} else {
				http.Error(w, "Дополнительные данные после JSON", http.StatusBadRequest)
			}

			return
		}

		task, err := store.Add(input.Title, input.Priority)

		if err != nil {
			http.Error(w, err.Error(), http.StatusBadRequest)
			return
		}

		w.Header().Set("Content-Type", "application/json; charset=utf-8")
		w.WriteHeader(http.StatusCreated)

		json.NewEncoder(w).Encode(task)
	})
	return mux
}
