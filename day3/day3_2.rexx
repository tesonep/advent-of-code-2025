NUMERIC DIGITS 150

total = 0

file = 'input.txt'

do while lines(file)
  line = linein(file)
  size = LENGTH(line)

  initial = 1
  result = 0

  DO y = 1 TO 12 BY 1  
    max = 0
    
    DO i = initial TO size + y - 12 BY 1
      val = SUBSTR(line, i, 1)
      if val > max then do
        max = val
        newInitial = i
      end
    END
    result = result * 10 + max
    initial = newInitial + 1
  END
      
  SAY result
  total = total + result
END

say 'TOTAL:' total

