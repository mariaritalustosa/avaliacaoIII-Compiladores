# Trabalho Prático III 
## Sobre o projeto
Implementação de uma linguagem de programação utilizando as ferramentas Flex e Bison, com suporte a:
- Variáveis e atribuições;
- Operações matemáticas;
- Condicionais;
- Funções sqrt e pow;
- Impressão com print.

## Requisitos
Flex, Bison e G++

### No Ubuntu:
```bash
sudo apt update
sudo apt install flex bison g++
```
No Windows, pode utilizar o WSL.

## Estrutura do projeto
```bash
linguagem-cpp/
├── .gitignore
├── lexer.l
├── parser.y
├── exemplo.txt
├── exemplo2.txt
└── exemplo3.txt
```
- **lexer.l**: especificação do analisador léxico, desenvolvido com Flex.
- **parser.l**: gramática e ações semânticas, desenvolvidas com Bison.
- **exemplo.txt**, **exemplo2.txt**, **exemplo3.txt**: programas de exemplo para testar o trabalho.
  
## Compilação
Na pasta do projeto, executo os comandos abaixo para gerar o analisador sintático, o analisador léxico e o executavél:
```bash
bison -d -o parser.cc parser.y
flex -o lexer.cc lexer.l
g++ -o compilador parser.cc lexer.cc -lfl
```
## Execução 
Depois da compilação, execute o programa informando os arquivos de entrada:
```bash
./compilador exemplo.txt
./compilador exemplo2.txt
./compilador exemplo3.txt
```
