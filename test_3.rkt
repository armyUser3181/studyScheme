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

(define ($PI_xxyy d)
    (define (iter i v)
        (define (col x)
            (* d (- (sqrt (- 1 (* x x)) ) x)))
        (if (> i (sqrt 0.5))
            v
            (iter (+ i d) (+ v (col i)))))
    ( * 8 (iter 0 0) ))

(define ($PI d)
    (define (iter p c)
        (define (hafe c)
            (sqrt (* 0.5 (+ c 1))))
        (if (< (- 1 c) d)
            (let ((s (sqrt (- 1 (* c c)))))
                (* (- 1 c) (/ 1 s) (/ 1 p) 2))
            (iter (* p 0.5) (hafe c))))
    (iter 0.25 (sqrt 0.5)))

($PI 0.00000001)


