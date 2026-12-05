package main

import "fmt"

func fac(n int) (int, error) {
	switch {
	case n < 0:
		return -1, fmt.Errorf("número inválido: %d", n)
	case n == 0:
		return 1, nil
	default:
		facAnterior, _ := fac(n - 1)
		return n * facAnterior, nil
	}
}

func fac2(n uint) uint {
	switch {
	case n == 0:
		return 1
	default:
		return n * fac2(n-1)
	}
}

func main() {
	result, _ := fac(5)
	fmt.Println(result)

	_, err := fac(-4)
	if err != nil {
		fmt.Println(err)
	}

	result2 := fac2(5)
	fmt.Println(result2)
}
