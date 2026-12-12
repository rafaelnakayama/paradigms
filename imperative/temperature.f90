program demo

        use, intrinsic :: iso_fortran_env, only: dp => real64
        implicit none ! Informacao dada na questao

        integer, parameter :: chao = 0

        real:: fahrenheit, celsius
        integer :: i, n

        real(dp) :: soma, termo, sinal
        integer :: denominador, termos

        integer :: lista_temp(5) = [1,13,14,20,53]
        integer :: x

        print *, "Informe o valor de N: "
        read(*, *) n

        ! Tabela de celsius para fahrenheit
        do i = chao, n, 10
                celsius = i
                fahrenheit = (celsius * (9.0/5.0) + 32)
                print '(F8.2, 2X, F8.2)', celsius, fahrenheit
        end do

        ! Leibeniz com formatacao pedida
        soma = 0.0_dp
        sinal = 1.0_dp
        denominador = 1
        termos = 0
        termo = 1.0_dp

        do while (termo >= 1.0e-8_dp)
                soma = soma + sinal * termo
                termos = termos + 1
                sinal = -sinal                  ! alterna entre + e -
                denominador = denominador + 2   ! 1, 3, 5, 7...
                termo = 1.0_dp / denominador
        end do

        print '(A, F12.9, A, I0)', 'pi = ', 4 * soma, ' termos: ', termos

        ! Select case de lista de temperaturas

        do x = 1, 5, 1
                select case (lista_temp(x))
                case (:10) ! menor que
                        print *, 'gramado'
                case (30:) ! maior que
                        print *, 'paraiba'
                case (23) ! igual a
                        print*, 'temperatura humanamente suportavel'
                end select
        end do

        ! Alguns valores nao vao printar nada, porque nao entram em nenhum dos cases e nao coloquei um default, no fortran 'case default'


        ! Por que implicit none e recomendado?
        ! Sem ele, o Fortran aceita variaveis nao declaradas e escolhe o tipo pela
        ! primeira letra do nome: de I a N vira integer, qualquer outra vira real.
        ! A variavel contador comeca com C, entao viraria real, mesmo devendo ser inteira.
        ! Alem disso, um nome digitado errado criaria uma variavel nova, sem valor definido.
        ! Com implicit none, esses erros aparecem na compilacao.

end program demo
