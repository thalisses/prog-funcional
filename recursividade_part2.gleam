import sgleam/check
import gleam/int

// 7) Projete uma função que receba como parâmetro um número natural n e um valor v e crie uma nova
// lista com n repetições do valor v.


// 8) Projete uma função que receba como entrada um número a e um número natural n e calcule o valor
// aˆn.


// 9) Projete uma função que receba como parâmetro um número natural n e calcule o produto dos números
// 1, 2, ... , n.


// 10) Recursão indireta é quando duas ou mais funções chamam uma a outra. Defina duas funções impar e
// par, uma em termos da outra, isto é, a função impar deve chamar a função par e a função par deve
// chama a função impar (a recursão para no caso base).


// 11) Projete uma função que calcule a amplitude dos valores de uma lista de números, isto é, a diferença
// entre o valor máximo e mínimo da lista. Dica: crie um plano e use funções auxiliares.


// 12) Projete uma função que determine o tamanho médio das strings de uma lista. Dica: crie um plano e
// use funções auxilares.

// 25) Dados duas listas lsta e lstb, defina uma função que verifique se lsta é prefixo de lstb, isto é lstb
// começa com lsta.

pub fn sao_prefixo(lsta: List(a), lstb: List(a)) -> Bool {
    case lsta {
        [] -> True
        [primeiro_a, ..resto_a] -> {
            case lstb {
                [] -> False
                [primeiro_b, ..resto_b] -> {
                    case primeiro_a == primeiro_b {
                        True -> sao_prefixo(resto_a, resto_b)
                        False -> False
                    }
                }
    }
}
    } 
}


pub fn sao_prefixo_examples() {
    check.eq(sao_prefixo([], []), True)
    check.eq(sao_prefixo([], [1, 2, 3, 4]), True)
    check.eq(sao_prefixo([1, 2, 3, 4], []), False)
    check.eq(sao_prefixo([1, 2], [1, 2, 3, 4]), True)
    check.eq(sao_prefixo([1, 5], [1, 2, 3, 4]), False)
}


// questão 2 da prova: retornar o max dado um lista de inteiros.

pub fn qnd_lista(n: Int, lst: List(Int)) -> Int {
    case lst {
        [] -> 0
        [primeiro, ..resto] -> {
            case primeiro == n {
                True -> 1 + qnd_lista(n, resto)
                False -> qnd_lista(n, resto)
            }
        }
    }
}

pub fn max_lista(lst: List(Int)) -> Int {
    case lst {
        [] -> 0
        [primeiro, ..resto] -> {
            int.max(qnd_lista(primeiro, resto) + 1, max_lista(resto))
        }
    }
}

pub fn max_lista_examples () {
    check.eq(max_lista([]), 0)
    check.eq(max_lista([1, 2, 3]), 1)
    check.eq(max_lista([1, 1, 1, 4, 5]), 3)
    check.eq(max_lista([1, 4, 4, 4, 1, 1, 1, 4, 5]), 4)
}