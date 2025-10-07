// 1)
pub fn comeco_fim_igual(word) {
  let start = slice(word, 0, 1)
  let end = slice(word, -1, 1)
  end == start
}

// 2)
// comeco_fim_igual("agua" <> "boa") -> concatena o valor de "agua" + "boa"
// comeco_fim_igual("aguaboa") -> "aguaboa" substitui os valores de word na função
// let start = slice("aguaboa", 0, 1) -> o slice retorna "a", primeira letra
// let end = slice(word, -1, 1) -> o slice retorna "a" ultima letra
// "a" == "a" -> há uma comparação dos resultados e retorna um bool True


// 3)
// Análise: adicionar um 9 a mais em números que não tem 9 dígitos,
// desconsiderando o DDD.
// Definição dos tipos de dados: 
type Phone = String

//Especificação:
// Normaliza numero de celular para ter 9 dígitos desconsiderando o DDD.
// Produz um numero de 9 dígitos ou retorna o numero sem alteração.
pub fn normaliza_numero_celular(numero: Phone) -> Phone {
  let num_without_ddd = drop_start(numero, 5)
  let ddd = slice(numero, 0, 5)
  case length(num_without_ddd) > 9 {
      True -> numero
      False -> ddd <> "9" <> num_without_ddd
  }
}