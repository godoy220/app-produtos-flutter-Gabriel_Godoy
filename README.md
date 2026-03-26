# App de Cadastro de Produtos

Aplicativo em Flutter desenvolvido como atividade prática da disciplina de Desenvolvimento para Dispositivos Móveis. O projeto foca no uso do `Navigator` para transição entre múltiplas telas e na passagem/retorno de objetos entre elas.

**Nome:** Gabriel Godoy Motta  
**Turma:** 5ª Fase - Análise e Desenvolvimento de Sistemas (ADS) - Faculdade Senac Joinville

---

## Telas do Aplicativo (Screenshots)

| 1. Lista de Produtos | 2. Cadastro | 3. Detalhes |
| :---: | :---: | :---: |
| ![Lista](./screenshots/lista.png) | ![Cadastro](./screenshots/cadastro.png) | ![Detalhes](./screenshots/detalhes.png) |

---

## Fluxo de Navegação

1. **Tela 1 (Lista) -> Tela 2 (Cadastro):** O usuário clica no `FloatingActionButton` (+). O app utiliza `await Navigator.push()` para abrir o formulário e aguardar um objeto de retorno.
2. **Tela 2 (Cadastro) -> Tela 1 (Lista):** Após validar os dados (Nome e Preço), o botão "Salvar" cria uma instância da classe `Produto` e a retorna utilizando `Navigator.pop(context, produto)`. A Tela 1 recebe o dado, chama o `setState()` e atualiza a lista exibida.
3. **Tela 1 (Lista) -> Tela 3 (Detalhes):** O usuário clica em um item do `ListView`. O app utiliza `Navigator.push()` enviando o objeto `Produto` selecionado diretamente pelo construtor da Tela 3, que exibe os detalhes formatados.

---

## Como executar o projeto

1. Certifique-se de ter o [Flutter SDK](https://docs.flutter.dev/get-started/install) instalado.
2. Clone este repositório:
   ```bash
   git clone https://github.com/godoy220/app-produtos-flutter-Gabriel_Godoy