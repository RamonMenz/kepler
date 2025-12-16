# 🌌 Kepler-20PB Molecule Simulator (em Erlang)

Este projeto simula um fenômeno químico misterioso do exoplaneta **Kepler-20PB**, onde moléculas de hidrogênio e oxigênio são geradas aleatoriamente e, após adquirirem energia suficiente, se combinam para formar uma partícula de água.

## 🚀 Objetivo

Simular o comportamento de moléculas energizadas de hidrogênio e oxigênio combinando-se em partículas de água. A combinação segue a fórmula:

```
2 hidrogênios + 1 oxigênio → 1 partícula de água
```

As moléculas:
- São geradas como **processos Erlang**;
- Precisam de 10 a 30 segundos para adquirir energia;
- Se combinam automaticamente ao atingir a energia mínima ideal.

---

## 🚀 Como funciona

- O processo `molecule_generator` gera átomos de **hidrogênio** e **oxigênio** de forma periódica (com intervalo configurável).
- Cada átomo criado é representado por um processo separado.
- Quando um átomo é "energizado", ele se declara pronto (`combiner:ready/2`).
- O processo `combiner` escuta os átomos prontos e forma moléculas de água (H₂O) quando há 2 hidrogênios e 1 oxigênio disponíveis.
- Todos os eventos são impressos no terminal.

---

## ⚙️ Requisitos

- [Erlang/OTP instalado](https://www.erlang.org/downloads)
- Variável de ambiente `PATH` configurada com o caminho do binário Erlang (ex: `C:\Program Files\Erlang OTP\bin`)

---

## 🛠️ Compilação

No Windows, basta executar o script de build:

```bash
.\build.bat
````

Isso compilará todos os arquivos `.erl` da pasta `src` e colocará os `.beam` em `ebin`.

---

## ▶️ Execução

No terminal, inicie o shell Erlang com os módulos:

```bash
erl -pa ebin
```

### 4. Inicie a simulação

```erlang
kepler_simulator:start(10).
% Inicia o simulador: moléculas serão geradas em intervalos aleatórios entre 5 e 10 segundos
```

### 5. Parar a simulação

```erlang
kepler_simulator:stop().
```

---

## ✅ Exemplo de saída

```text
Hidrogênio com ID 2 foi energizado após 15 segundos
Oxigênio com ID 5 foi energizado após 10 segundos
Combinação formada: H(2), H(3), O(5)
```

---

## 🧠 Objetivos didáticos

* Explorar concorrência e paralelismo com processos Erlang.
* Mostrar um exemplo prático do uso de `gen_server`.
* Simular uma lógica de combinação química com controle de estado.
