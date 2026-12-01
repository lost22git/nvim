{1 "stevearc/conform.nvim"
 :event :BufWritePre
 :opts {:default_format_opts {:lsp_format :fallback}
        :format_on_save {:lsp_format :fallback :timeout_ms 5000}
        ;; see :help conform-formatters
        :formatters_by_ft {:bash [:shfmt]
                           :basilisp [:cljfmt]
                           :clojure [:cljfmt]
                           :crystal [:crystal]
                           :css [:deno_fmt]
                           :dart [:dart_format]
                           :dune [:format-dune-file]
                           :elixir [:mix]
                           :fennel [:fnlfmt]
                           :gleam [:gleam]
                           :go [:gofmt :goimports]
                           :haskell [:ormolu]
                           :http [:kulala-fmt]
                           :html [:deno_fmt]
                           :janet [:janet-format]
                           :java [:google-java-format]
                           :javascript [:deno_fmt]
                           :javascriptreact [:deno_fmt]
                           :json [:jq]
                           :julia [:runic]
                           :just [:just]
                           :kotlin [:ktfmt]
                           :lisp [:cljfmt]
                           :lua [:stylua]
                           :nim [:nph]
                           :ocaml [:ocamlformat]
                           :python [:ruff_format]
                           :racket [:racketfmt]
                           :roc [:roc]
                           :rust [:rustfmt]
                           :scala [:scalafmt]
                           :scheme [:racketfmt]
                           :sh [:shfmt]
                           :swift [:swift]
                           :toml [:taplo]
                           :typescript [:deno_fmt]
                           :typescriptreact [:deno_fmt]
                           :v [:v]
                           :zig [:zigfmt]}
        :formatters {:racketfmt {:command "raco" :args ["fmt" "--limit" "50"]}
                     :scalafmt {:command "scala"
                                :args ["fmt" "-F" "--stdin" "-F" "--stdout"]}
                     :roc {:command "roc" :args ["fmt" "--stdin"]}}}}
