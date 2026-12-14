#lang sicp

( let ((msg "hello world") (msg_2 "end time")) 
  (display msg)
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
  
  (define (inputList)
    (define (inter arr)
      (let ((ch (read))) (
        if (equal? ch "end")
        arr (begin
          (inter arr)
          (cons ch arr)
        )
      ))
    )
    (inter '())
  )
  (display "enter: ")
  (inputList)
  (display msg_2)
)
