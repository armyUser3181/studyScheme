#lang sicp

; s(5 - ss(20 - 16ss) )

(define ($sin a d) 
    (define (iter a n)
        (define (sin-5-iter v n)
            (define (sin-5 v)
                (define (cul v1 v2)
                    (* v1 (- 5 (* v2 (- 20 (* 16 v2))))))
                (cul v (* v v)))
            (if (< 0 n)
                (sin-5-iter (sin-5 v) (- n 1))
                v))
        (if (>= (abs a) d)
            (iter (/ a 5) (+ n 1))
            (sin-5-iter a n)))
    (iter a 0))

($sin 1000.0 0.0000000000001)
(sin 1000.0)

(define ($pi d)
    (define (cul x y)
        (sqrt (* (/ y 4) (+ (* y y) (* x x) (* 2 x y) ) )))
    (cul (* d d) (- 1.0 (* d d)) ))

($pi 0.00000001)