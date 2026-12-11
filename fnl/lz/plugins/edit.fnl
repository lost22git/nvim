[{1 "lukas-reineke/indent-blankline.nvim"
  :main :ibl
  :opts {:indent {:char "▏"}}
  :keys [{1 "<Tab>i" 2 "<Cmd>IBLToggle<CR>" :mode [:n :v] :desc "[IBL] Toggle"}]}
 {1 "mbbill/undotree"
  :keys [{1 :<Leader>u 2 "<CMD>UndotreeToggle<CR>" :desc "[undotree] Toggle"}]}
 {1 "aaronik/treewalker.nvim"
  :opts {:highlight true :highlight_duration 300 :highlight_group :Visual}
  :keys (let [data [[:sh :Left]
                    [:sl :Right]
                    [:sk :Up]
                    [:sj :Down]
                    [:ssh :SwapLeft]
                    [:ssl :SwapRight]
                    [:ssk :SwapUp]
                    [:ssj :SwapDown]]]
          (icollect [_ [k v] (ipairs data)]
            {1 k
             2 (.. "<Cmd>Treewalker " v "<CR>")
             :mode (if (vim.startswith v :Swap) :n [:n :v])
             :desc (.. "[treewalker] " v)}))}]
