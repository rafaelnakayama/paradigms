; Conceito, receber nota e retornar status de um dado aluno

(defun conceito (nota)
  (cond ((< nota 4) "reprovado")
        ((< nota 7) "final") ; Aqui a nota ja eh 4 ou mais
        (t "aprovado")))

; Recursao em lista

(defun soma-notas (lista)
  (cond ((null lista) 0) ; Caso base, lista vazia
        (t (+ (first lista) (soma-notas (rest lista))))))

; Media: soma das notas dividida pela quantidade de notas

(defun media (lista)
  (float (/ (soma-notas lista) (length lista)))) ; float: sem ele sairia uma fracao

; Mapcar: aplica a funcao conceito a cada nota da lista

(defun conceitos (lista)
  (mapcar #'conceito lista))

; O apostrofo diz que '(7 8 9) eh um dado (lista). Sem ele, o Lisp tentaria
; chamar uma funcao de nome 7 com os argumentos 8 e 9, o que da erro.

; Testes

(print (conceito 3.9))
(print (conceito 4))
(print (conceito 7))
(print (soma-notas '(1 2 3 4 5)))
(print (media '(7 8)))
(print (conceitos '(3 5 7 10)))

; Mapcar com lista de listas: qual o resultado?

(print (mapcar #'first '((1 2) (3 4))))
