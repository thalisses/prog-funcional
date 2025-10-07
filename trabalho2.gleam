import sgleam/check
import gleam/string

// categoria de uma equipe
pub type Categoria {
    Menores
    Sub23
    Adultos
}

// tipo de inscrição de equipe
pub type Inscricao {
    Ate10Atletas
    MaisDe10Atletas
}

pub type Preco = Float

// Calcula o valor da inscrição de acordo com a *categoria* e a *inscricao*, com as seguintes regras:
// Para os Menores, a inscrição de cada atleta custa R$ 30,
// para os Sub23, R$ 40,
// e para os Adultos, R$ 50.
// Equipes de mais de 10 atletas recebem desconto de 10%.
pub fn valor_inscricao(categoria: Categoria, inscricao: Inscricao) -> Preco {
    case categoria, inscricao {
        Menores, Ate10Atletas -> 30.0
        Menores, MaisDe10Atletas -> 30.0 -.  30.0 *. 0.1
        Sub23, Ate10Atletas -> 40.0
        Sub23, MaisDe10Atletas -> 40.0 -. 40.0 *. 0.1
        Adultos, Ate10Atletas -> 50.0
        Adultos, MaisDe10Atletas -> 50.0 -. 50.0  *. 0.1
    }
}

pub fn valor_inscricao_examples() {
    check.eq(valor_inscricao(Menores, Ate10Atletas), 30.0)
    check.eq(valor_inscricao(Menores, MaisDe10Atletas), 27.0)
    check.eq(valor_inscricao(Sub23, Ate10Atletas), 40.0)
    check.eq(valor_inscricao(Sub23, MaisDe10Atletas), 36.0)
    check.eq(valor_inscricao(Adultos, Ate10Atletas), 50.0)
    check.eq(valor_inscricao(Adultos, MaisDe10Atletas), 45.0)
}



/// O estado de um editor de linha.
/// - esquerda é o conteúdo da linha a esquerda do cursor
/// - direita é o conteúdo da linha a direita do cursor
pub type Editor {
    Editor(esquerda: String, direita: String)
}

// Os comandos permitidos de edição
pub type Comando {
    MoverUmaPosicaoParaDireita
    MoverUmaPosicaoParaEsquerda
    InserirCaractere(caractere: String)
}

// Edita o estado do do *editor* através do *comando*, retorna o novo estado do editor após executar o comando.
pub fn editar (editor: Editor, comando: Comando) -> Editor {
    case comando {
        MoverUmaPosicaoParaDireita -> {
            let char_dir =  string.slice(editor.direita, 0, 1)
            let new_dir = string.slice(editor.direita, 1, string.length(editor.direita))
            Editor(editor.esquerda <> char_dir, new_dir)
        }
        MoverUmaPosicaoParaEsquerda -> {
            let char_esq =  string.slice(editor.esquerda, -1, 1)
            let new_esq = string.slice(editor.esquerda, 0, string.length(editor.esquerda) - 1)
            Editor(new_esq, char_esq <> editor.direita)
        }
        InserirCaractere(caractere) -> Editor(editor.esquerda <> caractere,  editor.direita)
    }
}


pub fn editar_examples() {
    check.eq(editar(Editor("Exemplo", " de teste"), MoverUmaPosicaoParaDireita), Editor("Exemplo ", "de teste"))
    check.eq(editar(Editor("Exemplo", " de teste"), MoverUmaPosicaoParaEsquerda), Editor("Exempl", "o de teste"))
    check.eq(editar(Editor("Exempl", " de teste"), InserirCaractere("o")), Editor("Exemplo", " de teste"))
    check.eq(editar(Editor("", ""), InserirCaractere("o")), Editor("o", ""))
    check.eq(editar(Editor("", ""), MoverUmaPosicaoParaDireita), Editor("", ""))
    check.eq(editar(Editor("", ""), MoverUmaPosicaoParaEsquerda), Editor("", ""))
}

