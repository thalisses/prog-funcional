import gleam/io
import gleam/string as string

pub fn area_retangulo(largura, altura) {
  largura *. altura
}

pub fn produto_anterior_posterior(n) {
  n * {n + 1} * {n - 1}
}

pub fn eh_par(n) {
  n%2 == 0
}

pub fn tem_tres_digitos(n) {
  100 <= n || n >= 999
}

pub fn maximo (n1, n2) {
  case n1 > n2 {
    True -> n1
    False -> n2 
  }
}

pub fn ordem(a, b, c) {
  case a > b && b > c {
    True -> io.println("decrescente")
    False -> case a < b && b < c {
      True -> io.println("crescente")
      False -> io.println("sem ordem")
    }
  }
}

pub fn so_primeira_maiuscula(palavra) {
  let pletra = string.slice(palavra, 0, 1)
  let pletra = string.uppercase(pletra)
  
  let resto = string.slice(palavra, 1, string.length(palavra))
  let resto = string.lowercase(resto)
  
  io.print(string.append(pletra, resto))
}


