NUMERIC DIGITS 150

total = 0

file = 'input.txt'

height = 0

do while lines(file)
  line = linein(file)
  width = LENGTH(line)
  map.height = line
  height = height + 1
END

total = 0

do columna=0 to width - 1
  l = ''
  do fila=0 to height - 1
     val = SUBSTR(map.columna, fila+1, 1)
    count = 0
     if val == '@' then do
       
       fil = fila - 1
       col= columna - 1
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila - 1
       col= columna
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila - 1
       col= columna + 1
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila
       col= columna - 1
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila
       col= columna + 1
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila + 1
       col= columna - 1
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila + 1
       col= columna
       if valueOf(fil, col) == '@' then count = count + 1

       fil = fila + 1
       col= columna + 1
       if valueOf(fil, col) == '@' then count = count + 1
     end
     if val == '@' & count < 4  then do
      l = l||'x'
      total = total + 1
     end
     else do
      l = l||val
     end
  end
  say l
end

say ' '

do columna=0 to width - 1
  l = ''
  do fila=0 to height - 1
     l = l||SUBSTR(map.columna, fila+1, 1)
  end
  say l
end

say 'TOTAL:' total

EXIT

valueOf:
PARSE ARG f,c
       if f >= 0 & f < width & c >= 0 & c < height then do
         RETURN SUBSTR(map.c, f+1, 1)
       end
      
       RETURN ' '



