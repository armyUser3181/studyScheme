#lang sicp

( let ((msg "hello world") (msg_2 "end time")) 
  
  (define (fac x) 
    (define (inter i) (
        if(= i 0) 1 
        (* i (inter (- i 1)))))
    (inter x)
  )
  (define (forEachRangePrint max loop)
    (define (inter index)(
        if (< (+ index 1) max) ( begin
            (display (loop index))
            (inter (+ index 1))
        ) (loop index)
    ))
    (if (< max 1) #f (inter 0) )
  )
  (define (callFac x) (begin
    (newline)
    (fac x)
  ))

  (define ($read-line)
    (define (inter arr ch) ( 
      if (or (char=? ch #\newline) (char=? ch #\return))
        arr 
        (inter (cons ch arr) (read-char))
    ))
    (list->string (reverse ( inter '() (read-char) )))
  )

  (define (of-number-sing-list input)
    (define (inter sour dest buffer) (
      if (null? sour) dest (
        let ((ch (car sour)))
        (if (char<=? #\0 ch #\9) 
          (inter (cdr sour) dest (cons ch buffer))
        (inter (cdr sour) (cons ch (if (null? buffer) 
          dest
          (cons ( string->number (list->string buffer) ) dest)
        )) '())
    ))))
    (reverse (inter (string->list input) '() '()) )
  )

  

  ;($read-line)
  (of-number-sing-list "hello world")
)
