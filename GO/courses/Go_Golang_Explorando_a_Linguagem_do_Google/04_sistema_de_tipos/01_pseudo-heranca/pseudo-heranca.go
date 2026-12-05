package main

import "fmt"

type carro struct {
	nome            string
	velocidadeAtual int
}

type ferrati struct {
	carro       // campos anonimos
	turboLigado bool
}

func main() {
	f := ferrati{}
	f.nome = "F40"
	f.velocidadeAtual = 0
	f.turboLigado = true

	fmt.Printf("A ferrari %s está com o turbo ligado? %v\n", f.nome, f.turboLigado)
	fmt.Println(f)
}
