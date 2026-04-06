package main

import (
	"fmt"
	"log"
	"net/http"
)

const Port = "80"

type Config struct{}

func main() {
	app := Config{}

	log.Printf("Starting API Gateway on port %s", Port)

	serve := &http.Server{
		Addr:    fmt.Sprintf(":%s", Port),
		Handler: app.routes(),
	}

	err := serve.ListenAndServe()
	if err != nil {
		log.Fatalf("Error starting server: %v", err)
	}
}
