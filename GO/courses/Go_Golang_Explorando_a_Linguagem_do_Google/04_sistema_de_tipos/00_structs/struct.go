package main

import (
	"fmt"
	"strings"
)

type produto struct {
	nome     string
	preco    float64
	desconto float64
}

type item struct {
	produtoID int
	qtde      int
	preco     float64
}

type pedido struct {
	userID int
	itens  []item
}

func (p pedido) valorTotal() float64 {
	total := 0.0
	for _, item := range p.itens {
		total += item.preco * float64(item.qtde)
	}
	return total
}

// Método: funcao com receiver(receptor)
func (p produto) precoComDesconto() float64 {
	return p.preco * (1 - p.desconto)
}

type pessoa struct {
	nome      string
	sobrenome string
}

func (p pessoa) getNomeCompleto() string {
	return p.nome + " " + p.sobrenome
}

func (p *pessoa) setNomeCompleto(nomeCompleto string) {
	partes := strings.Split(nomeCompleto, " ")
	p.nome = partes[0]
	p.sobrenome = partes[1]

}

func main() {
	var produto1 produto
	produto1 = produto{
		nome:     "lápis",
		preco:    1.19,
		desconto: 0.05,
	}
	fmt.Println(produto1, produto1.precoComDesconto())
	produto2 := produto{"Notebook", 1989.90, 0.10}
	fmt.Println(produto2, produto2.precoComDesconto())

	pedido := pedido{
		userID: 1,
		itens: []item{
			item{produtoID: 1, qtde: 2, preco: 12.10},
			item{2, 12, 15.10},
			item{3, 25, 7.19},
		},
	}

	fmt.Printf("Valor total do pedido é R$ %.2f\n", pedido.valorTotal())

	p1 := pessoa{"Pedro", "Silva"}
	fmt.Println(p1.getNomeCompleto())

	p1.setNomeCompleto("Luiz Egito")
	fmt.Println(p1.getNomeCompleto())
}
