import sgleam/check
import gleam/int


// 6) Projete uma função que concatene todos os elementos de uma lista de strings.

// concatena todos os elemento de uma lista de strings
pub fn concatena_lista(l: List(String)) -> String {
    case l {
        [] -> ""
        [primeiro, ..resto] -> {
            primeiro <> concatena_lista(resto)
        }
    }
}

pub fn concatena_lista_examples() {
    check.eq(concatena_lista([]), "")
    check.eq(concatena_lista(["a", "b", "c", "d"]), "abcd")
}

// 7) Projete uma função que determine a quantidade de elementos de uma lista de números.

// determina a quantidade de elementos dado uma lista *l*.
pub fn qtd_elementos(l: List(Int)) -> Int {
    case l {
        [] -> 0
        [_, ..resto] -> {
            1 + qtd_elementos(resto)
        }
    }
    
}

pub fn qtd_elementos_examples() {
    check.eq(qtd_elementos([]), 0)
    check.eq(qtd_elementos([1, 2, 3, 4]), 4)
}


// 8) Projete uma função que converta uma lista de números para uma lista de strings (use a função
// int.to_string).

// retorna uma lista de string dado uma lista de inteiros *lst*
pub fn lista_de_inteiros(lst: List(Int)) -> List(String) {
    case lst {
        [] -> []
        [primeiro, ..resto] -> [int.to_string(primeiro), ..lista_de_inteiros(resto)]
    }
}

pub fn lista_de_inteiros_examples() {
    check.eq(lista_de_inteiros([]), [])
    check.eq(lista_de_inteiros([1, 2, 3, 4]), ["1", "2", "3", "4"])
}


// 9) Projete uma função que crie uma nova lista removendo as strings vazias de uma lista de strings.

// retorna uma lista com as strings vazias removidas à partir de uma lista de strings *lst*.
pub fn remove_strings_vazias(lst: List(String)) -> List(String) {
    case lst {
        [] -> []
        [primeiro, ..resto] -> case primeiro {
            "" -> remove_strings_vazias(resto)
            _ -> [primeiro, ..remove_strings_vazias(resto)]
        }
    }
}

pub fn remove_strings_vazias_examples() {
    check.eq(remove_strings_vazias([]), [])
    check.eq(remove_strings_vazias(["1", "", "2", "3", "4", ""]), ["1", "2", "3", "4"])
}

// 10) Projete uma função que verifique se todos os elementos de uma lista de booleanos são verdadeiros. Se
// a sua implementação inicial utilizar condicional para fazer a chamada recursiva, faça uma versão que
// não utilize condicional.

// verifica se todos os elementos de uma lista *lst* são verdadeiro, caso seja, retorna True, se não for
// todos elementos True retorna False.
pub fn verifica_true_lista(lst: List(Bool)) -> Bool {
    case lst {
        [] -> True
        [primeiro, ..resto] -> primeiro && verifica_true_lista(resto)
    }
}

pub fn verifica_true_lista_examples() {
    check.eq(verifica_true_lista([]), True)
    check.eq(verifica_true_lista([True, True, True]), True)
    check.eq(verifica_true_lista([True, True, False]), False)
    check.eq(verifica_true_lista([False]), False)
}

// 11) Projete uma função que verifique se uma lista de números está em ordem não decrescente. Dica: use
// dois casos base.

// verifica se uma lista de inteiros *lst* está em ordem crescente.
pub fn verifica_ordem_crescente(lst: List(Int)) -> Bool {
    case lst {
        [] | [_] -> True
        [primeiro, segundo, ..resto] -> primeiro <= segundo && verifica_ordem_crescente(resto)
    }
}

pub fn verifica_ordem_crescente_examples() {
    check.eq(verifica_ordem_crescente([]), True)
    check.eq(verifica_ordem_crescente([1, 2, 3, 4]), True)
    check.eq(verifica_ordem_crescente([1, 1, 1, 1]), True)
    check.eq(verifica_ordem_crescente([1, 2, 5, 4]), False)
}

// 12) Defina uma função que que receba como entrada uma lista e devolva uma lista com os mesmos elementos
// da entrada mas em ordem contrária. Dica: projete uma função auxiliar para adicionar um elemento
// no final de uma lista.

// adiciona elemento *n* no final de uma lista *lst*.
pub fn adiciona_no_final(n: a, lst: List(a)) -> List(a) {
    case lst {
        [] -> [n]
        [primeiro, ..resto] -> [primeiro, ..adiciona_no_final(n, resto)]
    }
}

pub fn adiciona_no_final_examples () {
    check.eq(adiciona_no_final(1, []), [1])
    check.eq(adiciona_no_final(2, [1]), [1, 2])
    check.eq(adiciona_no_final(5, [1, 2, 3, 4]), [1, 2, 3, 4, 5])
    check.eq(adiciona_no_final(9, [1, 1, 1, 4]), [1, 1, 1, 4, 9])
}

// Devolve uma lista *lst* invertida, com os mesmos elementos, em ordem contrária.
pub fn inverte_lista(lst: List(a)) -> List(a) {
    case lst {
        [] -> []
        [primeiro, ..resto] -> adiciona_no_final(primeiro, inverte_lista(resto))
    }
}

pub fn inverte_lista_examples () {
    check.eq(inverte_lista([]), [])
    check.eq(inverte_lista([1]), [1])
    check.eq(inverte_lista([1, 2, 3, 4]), [4, 3, 2, 1])
    check.eq(inverte_lista([1, 1, 1, 4]), [4, 1, 1, 1])
}


// 13) Vimos em sala como fazer uma busca em uma lista de associações. No exemplo que vimos, a lista
// era utilizada para associar strings com números. Agora você deve projetar uma função que receba
// como parâmetro uma lista de associações, uma chave (string) e um valor (inteiro) e atualize a lista de
// associações, isto é, adicione a associação se a chave não estiver presente ou atualize o valor associado
// com a chave se a chave já estiver presente.

// Associação entre chave e valor.
pub type Par {
    Par(chave: String, valor: Int)
}

// Atualiza a lista de associações *lst*, adiciona a chave *chave* e o valor *valor* caso não exista na lista 
// a chave ou atualiza o valor da chave caso a chave já exista.
pub fn atualiza_lista_associacoes(lst: List(Par), chave: String, valor: Int) -> List(Par) {
    case lst {
        [] -> [Par(chave, valor)]
        [primeiro, ..resto] -> {
            case primeiro.chave == chave {
                True -> [Par(chave, valor), ..resto]
                False -> [primeiro, ..atualiza_lista_associacoes(resto, chave, valor)]
            }
        }
    }
}

pub fn atualiza_lista_associacoes_examples() {
check.eq(atualiza_lista_associacoes([], "casa", 3), [Par("casa", 3)])
check.eq(atualiza_lista_associacoes([Par("nada", 3), Par("outra", 2)], "casa", 5), [Par("nada", 3), Par("outra", 2), Par("casa", 5)])
check.eq(atualiza_lista_associacoes([Par("nada", 3), Par("outra", 2)], "nada", 5), [Par("nada", 5), Par("outra", 2)])
check.eq(atualiza_lista_associacoes([Par("nada", 3), Par("outra", 2)], "outra", 5), [Par("nada", 3), Par("outra", 5)])
}


// 14) Projete uma função que determine o valor máximo de uma lista de inteiros.

// Determina o valor máximo de uma lista de inteiros *lst*.
pub fn valor_max (lst: List(Int)) -> Result(Int, Nil) {
    case lst {
        [] -> Error(Nil)
        [primeiro, ..resto] -> {
            case valor_max(resto) {
                Error(Nil) -> Ok(primeiro)
                Ok(maximo_resto) -> Ok(int.max(primeiro, maximo_resto))
            }
        }
    }
}

pub fn valor_max_examples() {
    check.eq(valor_max([]), Error(Nil))
    check.eq(valor_max([1]), Ok(1))
    check.eq(valor_max([1, 2, 3, 4]), Ok(4))
    check.eq(valor_max([4, 1, 1, 4]), Ok(4))
}


// 15) Projete uma função que crie uma lista de números a partir de uma lista de strings convertendo cada
// string para um número (use a função int.parse).

// Converte uma lista de strings *lst* para uma lista de números, retorna Ok(List(Int)) se
// a operação for bem sucedida, e Error(Nil) se ocorrer algum erro na conversão.
pub fn string_para_int (lst: List(String)) -> Result(List(Int), Nil) {
    case lst {
        [] -> Ok([])
        [primeiro, ..resto] -> {
            case int.parse(primeiro) {
                Ok(primeiro) -> case string_para_int(resto) {
                    Ok(resto) -> Ok([primeiro, ..resto])
                    _ -> Error(Nil)
                }
                _ -> Error(Nil)
            }
        }
    }
}

pub fn string_para_int_examples () {
    check.eq(string_para_int([]), Ok([]))
    check.eq(string_para_int(["1"]), Ok([1]))
    check.eq(string_para_int(["1", "", "2", "3",]), Error(Nil))
    check.eq(string_para_int(["1", "2", "3", "4"]), Ok([1, 2, 3, 4]))
}