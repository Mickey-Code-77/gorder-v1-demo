package main

import (
	"common/config"
	"github.com/spf13/viper"
	"io"
	"log"
	"net/http"
)

func init() {
	if err := config.NewViperConfig(); err != nil {
		log.Fatal(err)
	}
}

func main() {
	log.Printf(viper.GetString("order.service-name"))

	log.Println("Listening:7707")
	mux := http.NewServeMux()
	mux.HandleFunc("/", func(writer http.ResponseWriter, request *http.Request) {
		_, _ = io.WriteString(writer, "<h1>Welcome to Home</h1>")
	})
	if err := http.ListenAndServe(":7707", mux); err != nil {
		log.Fatal(err)
	}
}
