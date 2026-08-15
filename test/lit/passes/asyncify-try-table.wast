;; Asyncify must Flatten try_table (new wasm-eh) instead of UNREACHABLE.
;; RUN: wasm-opt %s --enable-exception-handling --asyncify --pass-arg=asyncify-imports@env.pause -S -o - | filecheck %s

(module
  (import "env" "pause" (func $pause))
  (tag $e (param i32))
  (memory 1 2)

  ;; CHECK: (export "asyncify_get_state"
  ;; CHECK: (func $foo
  ;; CHECK:  (try_table
  (func $foo (export "foo")
    (block $catch (result i32)
      (try_table (catch $e $catch)
        (call $pause)
        (return (i32.const 0))
      )
      (unreachable)
    )
    (drop)
  )
)
