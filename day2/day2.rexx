NUMERIC DIGITS 64

invalids = 0

file = 'input.txt'

do while lines(file)
  line = linein(file)
  hyphen = POS('-', line)
  fromId = SUBSTR(line, 1, hyphen - 1)
  toID = SUBSTR(line, hyphen + 1)

  DO id = fromId TO toID BY 1
  
    size = LENGTH(id)
    
    DO i = 1 TO size % 2 BY 1 
      piece = SUBSTR(id, 1, i)

      try = piece
      DO x = 2 TO size % i BY 1
        try = try||piece
      END

      if(id == try)then do
        say '****' try
        invalids = invalids + try
        LEAVE
      end  
    END
  END
END

say 'TOTAL:' invalids

