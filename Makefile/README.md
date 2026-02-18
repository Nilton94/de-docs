# Fontes
* [Makefile Tutorial]('https://makefiletutorial.com/')
# Introdução

<details>
<summary> <strong>Conceito</strong> </summary>

- Makefile surge no contexto de linguagens compiladas para recompilar partes do código.
- No contexto do Python, uma linguagem interpretada, o uso mais comum no meu entendimento seria para encapsular uma série de execuções em poucos comandos, como build de um dockerfile, execução de um app, execução de bash scripts, etc.
- Mesmo no contexto do Python, o Make segue sendo uma forma de acompanhar mudanças em arquivos e fazer o rebuilt deles, para que tudo funcione perfeitamento. Para isso, ele mantem um grafo de dependências.
- Para que funcione, o arquivo precisa ser escrito exatamente `Makefile`

</details>

<details>

<summary><strong>Estrutra</strong></summary>

- O arquivo Makefile deve seguir a seguinte estrutura ([Fonte]('https://medium.com/aigent/makefiles-for-python-and-beyond-5cf28349bf05')):
```
target: dependency1, dependency2, …
<TAB>recipe line
<TAB>recipe line
…
```
- Target é o que precisa ser "executado.
- Dependency{1,2} são os arquivos fonte usados para criar o target.

</details>

<details>

<summary><strong>Exemplo</strong></summary>

- Comando para copiar arquivo de um diretório para outro.
```
dist/config.yaml: src/config.yaml
    cp -f src/config.yaml dist/config.yaml

make dist/config.yaml
```

</details>
