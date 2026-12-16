;; What follows is a "manifest" equivalent to the command line you gave.
;; You can store it in a file that you may then pass to any 'guix' command
;; that accepts a '--manifest' (or '-m') option.

(concatenate-manifests
 (list
  ;; ?
  ;; XXX: It is *CRITICALLY IMPORTANT* this comes before the
  ;; compilation & testing tools below! If you change this order, you can break
  ;; the compilation!
  (package->development-manifest (specification->package "clang"))
  ;; Compilation & testing tools
  (specifications->manifest
   (list "gcc-toolchain" "python" "libedit" "make" "cmake"))
  ;; Utilities
  (specifications->manifest
   (list "coreutils" "moreutils"
         "grep" "sed" "gawk"))))
