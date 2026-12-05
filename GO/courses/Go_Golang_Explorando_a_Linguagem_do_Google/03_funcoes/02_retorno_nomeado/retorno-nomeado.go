package main

import "fmt"

func trocar(p1, p2 int) (segundo int, primeiro int) {
	segundo = p2
	primeiro = p1
	return // retorno limpo (isso retorna segundo, primeiro pois você ja especificou na linha 3)
}

func main() {
	x, y := trocar(2, 3)
	fmt.Println(x, y)
}
