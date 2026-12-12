preco :: Double -- Valores nao recebem seta
desconto :: Double -> Double
preco_final :: Double

-- Definicoes:

preco = 100.0
desconto valor = valor - (valor * 0.10) -- Funcao: recebe um valor e tira 10%
preco_final = desconto preco

-- Case do Haskell

faixa :: Double -> String -- Analisa um double e retorna uma String

faixa n_exemplo
	| n_exemplo < 50 = "barato"
	| n_exemplo >= 50 && n_exemplo < 200 = "medio"
	| otherwise = "caro" -- Equivalente ao else 

-- Recursividade

contaCaros :: [Double] -> Int -- Conta quantos precos da lista sao "caro"

contaCaros [] = 0 -- Caso base: lista vazia
contaCaros (x:xs)
	| faixa x == "caro" = 1 + contaCaros xs -- Conta o x e segue no resto
	| otherwise = contaCaros xs -- Nao conta o x, mas segue no resto

-- Map: aplica a funcao desconto a cada elemento da lista

descontaTodos :: [Double] -> [Double]

descontaTodos precos = map desconto precos

-- Nenhuma dessas funcoes tem efeito colateral: o resultado depende apenas
-- dos parametros, e elas nao alteram variaveis, nao leem entrada e nao
-- imprimem nada. O map retorna uma lista nova, a original nao muda.
