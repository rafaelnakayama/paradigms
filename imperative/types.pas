program Types;

{$R+}

{ TNota e mais seguro que integer porque so aceita valores de 0 a 10
Seu range de valores ja se encontra definido}

type
	TNota = 0..10;
	TSituacao = (Reprovado, Final, Aprovado);

var
	Notas: array[1..4] of TNota;
	Entrada: integer;
	SomaNotas: integer;
	MediaAluno: real;
	Situacao: TSituacao;
	i: integer;

begin

	{ O bloco entre begin e main. Funciona como o main()
	do C, vale tambem resslatar que as instrucoes sao registradas
	em uma sequencia linear, uma depois da outra}


	for i:= 1 to 4
		do begin
			repeat
				write('Nota ', i, ': ');
				readln(Entrada);
			until (Entrada >= 0) and (Entrada <= 10);
			Notas[i] := Entrada;
		end;

	SomaNotas := 0;
	for i:= 1 to 4
		do SomaNotas := SomaNotas + Notas[i];

	MediaAluno := SomaNotas / 4;

	case Trunc(MediaAluno) of
		0..3:
		begin
			Situacao := Reprovado;
		end;

		4..6:
		begin
			Situacao := Succ(Reprovado);
		end;

		7..10:
		begin
			Situacao := Aprovado;
		end;
	end;

	writeln('Media: ', MediaAluno:5:2);

	case Situacao of
		Reprovado:
		begin
			writeln('Situacao: Reprovado (codigo ', Ord(Situacao), ')');
		end;

		Final:
		begin
			writeln('Situacao: Final (codigo ', Ord(Situacao), ')');
		end;

		Aprovado:
		begin
			writeln('Situacao: Aprovado (codigo ', Ord(Situacao), ')');
		end;
	end;

end.
