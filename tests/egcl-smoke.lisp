(require :asdf)
(asdf:initialize-source-registry
 (list :source-registry
       (list :directory (merge-pathnames "../" (uiop:pathname-directory-pathname *load-truename*)))
       :inherit-configuration))
(asdf:load-system "puri")
(let ((uri (puri:parse-uri "https://example.org:8443/a?b=c#d")))
  (assert (string= "example.org" (puri:uri-host uri)))
  (assert (= 8443 (puri:uri-port uri)))
  (assert (string= "/a" (puri:uri-path uri)))
  (assert (string= "https://example.org:8443/next" (puri:render-uri (puri:merge-uris "/next" uri) nil))))
(format t "PURI-PASS~%")
