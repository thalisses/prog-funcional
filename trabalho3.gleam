import gleam/string
import gleam/list
import sgleam/check

// Devolve uma lista com todos os nomes de uma lista de nomes que tenham mais que cinco caracteres,
// a partir de uma lista de strings *lst*.
pub fn nomes_com_mais_de_cinco_caracteres(lst: List(String)) -> List(String) {
    list.filter(lst, fn(nome) -> Bool {string.length(nome) > 5})
}

pub fn nomes_com_mais_de_cinco_caracteres_examples() {
    check.eq(nomes_com_mais_de_cinco_caracteres([]), [])
    check.eq(nomes_com_mais_de_cinco_caracteres(["Ana", "João", "Mariele", "Carlos"]), ["Mariele", "Carlos"])
}

// devolve uma lista com o caractere na posição i (ou vazio se o índice for inválido) de cada string da lista *lst*.
pub fn caracteres_na_posicao(lst: List(String), i: Int) -> List(String) {
    list.map(lst, fn(s) -> String {string.slice(s, i, 1)})
}

pub fn caracteres_na_posicao_examples() {
    check.eq(caracteres_na_posicao([], 0), [])
    check.eq(caracteres_na_posicao(["Ana", "João", "Mariele", "Carlos"], 0), ["A", "J", "M", "C"])
    check.eq(caracteres_na_posicao(["Ana", "João", "Mariele", "Carlos"], 1), ["n", "o", "a", "a"])
    check.eq(caracteres_na_posicao(["Ana", "João", "Mariele", "Carlos"], 2), ["a", "ã", "r", "r"])
    check.eq(caracteres_na_posicao(["Ana", "João", "Mariele", "Carlos"], 5), ["", "", "l", "s"])
}

// devolve uma nova lista removendo as primeiras ocorrências de elementos
// repetidos da lista de entrada *lst*
pub fn unicos(lst: List(a)) -> List(a) {
    list.fold_right(lst, [], fn(acc, e) -> List(a) {
            case list.contains(acc, e) {
                True -> acc
                False -> [e, ..acc]
            }
        }
    )
}

pub fn unicos_examples() {
    check.eq(unicos([]), [])
    check.eq(unicos([3, 1, 7, 1, 7]), [3, 1, 7])
    check.eq(unicos([3, 1, 7, 3]), [1, 7, 3])
}

// Função recursiva em cauda que conta quantas vezes um elemento *e* aparece em uma lista *lst*.
pub fn conta_ocorrencias(lst: List(a), e: a) -> Int {
    conta_ocorrencias_loop(lst, e, 0)
}

// Função auxiliar que implementa a contagem de ocorrências de forma recursiva em cauda.
pub fn conta_ocorrencias_loop(lst: List(a), e: a,  acc: Int) -> Int {
    case lst {
        [] -> acc
        [primeiro, ..resto] -> {
            case primeiro == e {
                True -> conta_ocorrencias_loop(resto, e, acc + 1)
                False -> conta_ocorrencias_loop(resto, e, acc)
            }
        }
    }
}

pub fn conta_ocorrencias_examples() {
    check.eq(conta_ocorrencias([], 1), 0)
    check.eq(conta_ocorrencias([1, 2, 3, 4], 1), 1)
    check.eq(conta_ocorrencias([1, 2, 3, 4], 5), 0)
    check.eq(conta_ocorrencias([1, 2, 3, 4, 1], 1), 2)
    check.eq(conta_ocorrencias([1, 2, 3, 4, 5], 6), 0)
}