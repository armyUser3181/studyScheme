#lang sicp

(define (abs x) (if (< x 0) (- x) x))

(define (square x) (* x x) )

(square (abs -4) )

( (lambda (x y) ( + (square x) y )) 3 4 )

(define (f x y)
    (let ((a (+ 1 (* x y)))
          (b (- 1 y)))
         (+ (* x (square a))
           (* y b)
           (* a b))))

(f 2 2)

(define (max2 x y) (if (< x y) (y) (x)))

(define (endISEnd x)
  (let ((ch (read)))
  (if (equal? ch "end")
      x
      (cons ch (endISEnd x)))))

(endISEnd '())



