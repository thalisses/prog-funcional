// A nota final em um disciplina é calculada pela média simples de 4 avaliações que valem de 0 a 10. A
// partir da nota final os alunos ficam em um de três situações: Aprovado, alunos com nota final maior
// ou igual a 7. Reprovado, alunos com nota menor que 4. Exame, alunos com nota maior igual a 4
// e menores que 7. Projete uma função que indique a situação de um aluno dado as 4 notas das suas
// avaliações.

import sgleam/check

pub type Situacao {
    // nova final maior ou igual a 7
    Aprovado
    // nota maior ou igual a 4 e menor que 7
    Exame
    // nota menor que 4
    Reprovado
}

pub type Nota = Float

// Indica a *Situacao* do aluno dado as 4 notas (*n1*, *n2*, *n3*, *n4*) de suas avaliações
fn situacao_aluno(n1: Nota, n2: Nota, n3: Nota, n4: Nota) -> Situacao {
    let media = {n1 +. n2 +. n3 +. n4} /. 4.0
    case media {
       i if i <. 4.0 -> Reprovado
       i if i >=. 4.0 && i <. 7.0 -> Exame
       _ -> Aprovado
    }
} 

pub fn situacao_aluno_examples() {
    check.eq(situacao_aluno(3.0, 4.0, 4.0, 2.0), Reprovado)
    check.eq(situacao_aluno(5.0, 6.0, 5.0, 6.0), Exame)
    check.eq(situacao_aluno(7.0, 8.0, 9.0, 9.0), Aprovado)
}



import gleam/option.{type Option, Some, None}
// O Brasil institui há algum tempo um sistema de bandeira tarifária para sinalizar aos consumidores
// os custos reais de geração de energia. Nesse sistema, a bandeira verde indica condições favoráveis
// de geração de energia e a tarifa não sofre acréscimo. Já a bandeira amarela indica condições menos
// favoráveis e por isso a tarifa sofre um acréscimo de R$ 0,01874 para cada quilowatt-hora. A bandeira
// vermelha - patamar 1 indica condições mais custosas de geração e o acréscimo na tarifa é de R$ 0,03971
// para cada quilowatt-hora consumido. Por fim, a bandeira vermelha - patamar 2 indica condições ainda
// mais custosas e o acréscimo na tarifa é de R$ 0,09492 para cada quilowatt-hora consumido. Projete
// uma função que determine o valor final que o consumidor tem que pagar dado o seu consumo em
// quilowatt-hora, a tarifa básica do quilowatt-hora e a bandeira tarifária.

pub type TarifaBasica = Float

pub type Consumo = Float

pub type Bandeira {
    Verde
    Amarela
    Vermelha1
    Vermelha2
}

// Retorna o valor final a ser pago pelo consumidor dado o *consumo*, a *tarifa_basica*,
// e a *bandeira* da tarifa.
fn valor_energia(consumo: Consumo, tarifa_basica: TarifaBasica, bandeira: Bandeira) -> Float {
    case bandeira {
        Verde -> consumo *. tarifa_basica
        Amarela -> consumo *. tarifa_basica +. consumo *. 0.01874
        Vermelha1 -> consumo *. tarifa_basica +. consumo *. 0.03971
        Vermelha2 -> consumo *. tarifa_basica +. consumo *. 0.09492
    }
}

pub fn valor_energia_examples() {
    check.eq(valor_energia(5.0, 1.0, Verde), 5.0)
    check.eq(valor_energia(5.0, 1.0, Amarela), 5.0937)
    check.eq(valor_energia(5.0, 1.0, Vermelha1), 5.19855)
    check.eq(valor_energia(5.0, 1.0, Vermelha2), 5.4746)
}


// 12) Projete uma estrutura para representar resoluções 
// (largura e altura em pixels) de telas e imagens. Em seguida,
// a) Projete uma função que determine quantos mega pixels uma imagem tem dada a sua resolução.
// O número de megapixel pode ser caculado multiplicando-se a altura e largura e dividindo-se por
// 1 milhão.
// b) Projete uma função que indique se uma resolução tem aspecto (razão entre largura e altura)
// de 4:3, 16:9 ou outro (projete um tipo enumerado para representar o aspecto). Por exemplo, a
// resolução 1920 × 1080 tem aspecto 16:9, pois 1920 × 9 = 1080 × 16.
// c) Projete uma função que receba duas resoluções, uma de uma imagem e outra de uma tela, e
// verifique se a imagem pode ser exibida completamente na tela sem a necessidade de rotação ou
// mudança de tamanho


// tipos de dados
// resolução em pixels de telas e imagens.
pub type Resolucao {
    Resolucao(
        largura: Int,
        altura: Int
    )
}

pub type Aspecto {
    QuatroPorTres
    DezesseisPorNove
    Outro
}

// Devolve a quantidade de megapixels de uma imagem dado sua *resolucao*
pub fn quantos_megapixels(resolucao: Resolucao) -> Option(Int) {
    case resolucao.largura <= 0 || resolucao.altura <= 0 {
        True -> None
        False -> Some( {resolucao.largura * resolucao.altura} / 1_000_000)
    }
}

pub fn quantos_megapixels_examples() {
    check.eq(quantos_megapixels(Resolucao(-3, 0)), None)
    check.eq(quantos_megapixels(Resolucao(1240, 1980)), Some(2))
}

// Retorna o *Aspecto* se for do tipo mapeado ou retorna um *outro*
pub fn tem_aspecto(resolucao: Resolucao) -> Aspecto {
    case resolucao.largura * 3 == resolucao.altura * 4 {
        True -> QuatroPorTres
        False -> case resolucao.largura * 16 == resolucao.altura * 9 {
            True -> DezesseisPorNove
            False -> Outro
        }
    }
}

pub fn tem_aspecto_examples() {
  check.eq(tem_aspecto(Resolucao(1024, 768)), QuatroPorTres)
  check.eq(tem_aspecto(Resolucao(1080, 1920)), DezesseisPorNove)
  check.eq(tem_aspecto(Resolucao(600, 600)), Outro)
}

// Verifica se uma *imagem* pode ser exibida em uma *tela* comparando a resolução
// entre elas, retorna True a caso caiba e False se não couber.
pub fn img_pode_ser_exibida(img: Resolucao, tela: Resolucao) -> Bool {
    img.altura <= tela.altura && img.largura <= tela.largura
}

pub fn img_pode_ser_exibida_examples() {
  check.eq(img_pode_ser_exibida(Resolucao(300, 400), Resolucao(330, 450)), True)
  check.eq(img_pode_ser_exibida(Resolucao(330, 450), Resolucao(330, 450)), True)
  // altura não cabe
  check.eq(img_pode_ser_exibida(Resolucao(331, 400), Resolucao(330, 450)), False)
  // largura não cabe
  check.eq(img_pode_ser_exibida(Resolucao(330, 451), Resolucao(330, 450)), False)
}

// 10) Projete uma enumeração para representar as direções norte, leste, sul e oeste. Em seguida,
// a) Projete uma função que indique a direção oposta de uma dada direção.
// b) Projete uma função que indique qual é direção que está a 90 graus no sentido horário de outra
// direção.
// c) Projete uma função que indique qual é direção que está a 90 graus no sentido anti-horário de
// outra direção. Use a função do item b para fazer a implementação (não use seleção).
// d) Projete uma função que receba como entrada duas direções e indique quantos graus uma pessoa
// que está v

pub type Direcao {
    Norte
    Leste
    Sul
    Oeste
}

// indica a direção oposta dada um *direcao*
pub fn direcao_oposta(direcao: Direcao) -> Direcao {
    case direcao {
        Norte -> Sul
        Leste -> Oeste
        Sul -> Norte
        Oeste -> Leste
    }
}

pub fn direcao_oposta_examples() {
  check.eq(direcao_oposta(Norte), Sul)
  check.eq(direcao_oposta(Sul), Norte)
  check.eq(direcao_oposta(Leste), Oeste)
  check.eq(direcao_oposta(Oeste), Leste)
}

pub fn direcao_a_90_graus(direcao: Direcao) -> Direcao {
    case direcao {
        Norte -> Leste
        Leste -> Sul
        Sul -> Oeste
        Oeste -> Norte
    }
}

pub fn direcao_a_90_graus_examples() {
  check.eq(direcao_a_90_graus(Norte), Leste)
  check.eq(direcao_a_90_graus(Leste), Sul)
  check.eq(direcao_a_90_graus(Sul), Oeste)
  check.eq(direcao_a_90_graus(Oeste), Norte)
}


// Em uma determinada loja uma compra pode ser paga de diversas formas. Se o pagamento for com
// PIX ou dinheiro, o cliente tem 10% de desconto. Se o pagamento for com boleto, 8% de desconto. Se
// o pagamento for parcelado no cartão em até 3 vezes, não tem desconto. Se o pagamento for parcelado
// em mais de 3 vezes (no máximo em 12 vezes), então existe uma acréscimo de 12%. Projete uma função
// que receba como entrada o valor de uma compra e a forma de pagamento e produza o valor final que
// será pago pela compra.

// Análise
// Determinar o valor final de uma compra à partir da forma de pagamento
// escolhida, devolver o valor final na função.

// Tipos de dados

pub type FormaDePagamento {
    Dinheiro
    Pix
    Boleto
    ParceladoAte3Vezes
    ParceladoMaisDe3Vezes
}

// Determina o valor final de uma compra atraves do *valor* da compra
// e a *forma_de_pagamento*, respeitando as seguintes regras:
// Dinheiro ou Pix: 10% de desconto
// Boleto: 8% de desconto
// Parcelado até 3 vezes: valor integral
// Parcelado mais de 3 vezes: 12% de acrescimo
// retorno: Some(Float) | None
pub fn valor_final(valor: Float, forma_de_pagamento: FormaDePagamento) -> Option(Float) {
    case valor >. 0.0 {
        True -> case forma_de_pagamento {
            Dinheiro | Pix -> Some(valor -. valor *. 0.10)
            Boleto -> Some(valor -. valor *. 0.08)
            ParceladoAte3Vezes -> Some(valor)
            ParceladoMaisDe3Vezes -> Some(valor +. valor *. 0.12)
        }
        False -> None
    }
} 

pub fn valor_final_examples() {
    check.eq(valor_final(0.0, Dinheiro), None)
    check.eq(valor_final(200.0, Dinheiro), Some(180.0))
    check.eq(valor_final(200.0, Pix), Some(180.0))
    check.eq(valor_final(200.0, Boleto), Some(184.0))
    check.eq(valor_final(200.0, ParceladoAte3Vezes), Some(200.0))
    check.eq(valor_final(200.0, ParceladoMaisDe3Vezes), Some(224.0))
}