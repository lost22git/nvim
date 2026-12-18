{1 "stevearc/conform.nvim"
 :event :BufWritePre
 :opts {:default_format_opts {:lsp_format :fallback}
        :format_on_save {:lsp_format :fallback :timeout_ms 5000}
        ;; see :help conform-formatters
        :formatters_by_ft {:bash [:shfmt]
                           :basilisp [:cljfmt]
                           :clojure [:cljfmt]
                           :crystal [:crystal]
                           :css [:bun]
                           :dart [:dart_format]
                           :dune [:format-dune-file]
                           :elixir [:mix]
                           :fennel [:fnlfmt]
                           :gleam [:gleam]
                           :go [:gofmt :goimports]
                           :haskell [:ormolu]
                           :http [:kulala-fmt]
                           :html [:bun]
                           :janet [:janet-format]
                           :java [:google-java-format]
                           :javascript [:bun]
                           :javascriptreact [:bun]
                           :json [:jq]
                           :julia [:runic]
                           :just [:just]
                           :kotlin [:ktfmt]
                           :lisp [:cljfmt]
                           :lua [:stylua]
                           :moonbit [:moonbit]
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
                           :typescript [:bun]
                           :typescriptreact [:bun]
                           :v [:v]
                           :zig [:zigfmt]}
        :formatters {:bun {:command "bun"
                           :args ["fmt" "$FILENAME"]
                           :stdin false}
                     :moonbit {:command "moon"
                               :args ["fmt" "$FILENAME"]
                               :stdin false}
                     :racketfmt {:command "raco" :args ["fmt" "--limit" "50"]}
                     :roc {:command "roc" :args ["fmt" "--stdin"]}
                     :scalafmt {:command "scala"
                                :args ["fmt" "-F" "--stdin" "-F" "--stdout"]}}}}
