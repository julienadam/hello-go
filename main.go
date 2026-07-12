package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintf(w, "Hello world !")
	})

	fmt.Println("Listening to port 8142")
	http.ListenAndServe(":8142", nil)
}
