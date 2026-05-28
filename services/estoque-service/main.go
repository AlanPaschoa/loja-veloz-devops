package main

import (
	"fmt"
	"net/http"
)

func main() {
	http.HandleFunc("/estoque", func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json")
		fmt.Fprint(w, `[{"item": "Martelo", "quantidade": 3}]`)
	})

	fmt.Println("Serviço de Estoque rodando na porta 3002")
	http.ListenAndServe(":3002", nil)
}

