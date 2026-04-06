package main

import (
	"net/http"
)

func (app *Config) Gateway(w http.ResponseWriter, r *http.Request) {
	payload := jsonResponse{
		Error:   false,
		Message: "API Gateway is working",
	}

	_ = app.writeJSON(w, http.StatusAccepted, payload)
}
