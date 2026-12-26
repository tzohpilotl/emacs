;; -*- lexical-binding: t; -*-
(add-hook 'compilation-finish-functions
          (lambda (buf str)
            (if (null (string-match ".*exited abnormally.*" str))
                (progn
                  (run-at-time "2 sec" nil 'kill-buffer buf)
                  (message "No compilation errors.")))))
