-- Declaracoes dos valores

type Musica = (String, Int) -- Musica eh um tipo, necessita iniciar com maiuscula e ter o nome type antes

duracao :: Musica -> Int
duracao (_, a) = a 

titulo :: Musica -> String
titulo (b, _) = b

-- Playlist com recursao
playlist_minutos :: [Musica] -> Int
playlist_minutos [] = 0 -- Caso base
playlist_minutos (m:ms)
	| duracao m /= 0 = duracao m + playlist_minutos ms
	| otherwise = playlist_minutos ms

-- Filter

longas :: Int -> [Musica] -> [Musica]
longas limite ms = filter (\m -> duracao m > limite) ms

-- Main

main :: IO ()
main = do 
	print (playlist_minutos [("VivaLaVida", 10)])
	print (longas 8 [("VivaLaVida", 10), ("Trem", 5)])
	putStrLn "Final."
