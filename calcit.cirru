
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
  :files $ {}
    'app.comp.color-pad $ %{} 'FileEntry
      :defs $ {}
        'comp-color-pad $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-color-pad (states color)
            div
              {} $ :style $ {} (:padding 16)
              div
                {} $ :style ui/row
                comp-hundred color $ app.schema/Channel :h
                space-x 32
                comp-hundred color $ app.schema/Channel :l
                space-x 32
                comp-hundred color $ app.schema/Channel :s
                space-x 32
                comp-color-square states color
          :schema $ quote $ Fn respo.schema/States app.schema/Color (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-color-square $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-color-square (states color)
            let
                hint-slot $ use-state states (Map Tag Bool)
                  {} $ :hint? false
                state $ .get hint-slot
                color-text $ hsl100 color.:h color.:s color.:l
              div
                {}
                  :style $ .merge ui/center $ {} (:width 400) (:height 400) (:background-color color-text) (:cursor :pointer) (:position :relative)
                  :on-click $ fn (e d!)
                    fn-type $ Fn respo.schema/RespoEvent
                      Fn *dispatch-op (-> Unit) (:features :io :state)
                      -> Unit
                      :features :io :js-ffi :state
                    let
                        copied? $ expect-bool |copy-text-to-clipboard $
                          js-cast copy! $ Fn String (-> JsValue) (:features :js-ffi)
                          , color-text
                        next-state $ assoc (assoc state :hint? copied?) :copy-failed? $ not copied?
                      .set! hint-slot next-state d!
                      when copied? $ js-ffi.browser/set-timeout!
                        fn ()
                          fn-type $ Fn (-> Unit) (:features :io :state)
                          .set! hint-slot (assoc next-state :hint? false) d!
                        , 1200
                      , &unit
                <> color-text $ {} (:font-family ui/font-code) (:font-size 24)
                  :color $ if
                    > (:l color) 50
                    , :black :white
                if
                  or
                    .unwrap-or (get state :hint?) false
                    .unwrap-or (get state :copy-failed?) false
                  Some $ div
                    {} $ :style $ {} (:position :absolute) (:left 8) (:top -20) (:font-size 14) (:font-family ui/font-fancy)
                    <> $ if
                      .unwrap-or (get state :copy-failed?) false
                      , "|Copy failed" |Copied
                  , None
          :schema $ quote $ Fn respo.schema/States app.schema/Color (-> respo.schema/Component) (:features :io :js-ffi :state)
        'comp-hundred $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-hundred (color channel)
            let
                weight $ match channel
                  (:h) color.:h
                  (:s) color.:s
                  (:l) color.:l
                digit $ .rem weight 10
                decade $ / (- weight digit) 10
              div
                {} $ :style ui/row
                div
                  {} $ :style ui/row
                  keyed-> ({})
                    -> (range 10)
                      map $ fn (i)
                        keyed-element i $ let
                            current-weight $ + digit $ * 10 i
                            computed-color $ match channel
                              (:h)
                                hsl100 current-weight (:s color) (:l color)
                              (:s)
                                hsl100 (:h color) current-weight $ :l color
                              (:l)
                                hsl100 (:h color) (:s color) current-weight
                          div $ {}
                            :style $ .merge ui/center $ {} (:width 40) (:height 40) (:background-color computed-color) (:cursor :pointer) (:border-radius |0px)
                            :on $ {} $ :mouseenter
                              fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn app.schema/Op $ -> Unit
                                  -> Unit
                                  :features :js-ffi
                                d! $ app.schema/Op :color channel current-weight
                  keyed-> ({})
                    -> (range 10)
                      map $ fn (i)
                        keyed-element i $ let
                            current-weight $ + i $ * decade 10
                            computed-color $ match channel
                              (:h)
                                hsl100 current-weight (:s color) (:l color)
                              (:s)
                                hsl100 (:h color) current-weight $ :l color
                              (:l)
                                hsl100 (:h color) (:s color) current-weight
                          div $ {}
                            :style $ .merge ui/center $ {} (:width 40) (:height 40) (:background-color computed-color) (:cursor :pointer) (:border-radius |0px)
                            :on $ {} $ :mouseenter
                              fn (e d!)
                                fn-type $ Fn respo.schema/RespoEvent
                                  Fn app.schema/Op $ -> Unit
                                  -> Unit
                                  :features :js-ffi
                                d! $ app.schema/Op :color channel current-weight
          :schema $ quote $ Fn app.schema/Color app.schema/Channel (-> respo.schema/Component) (:features :io :js-ffi :state)
        'hsl100 $ %{} 'CodeEntry
          :code $ quote $ defn hsl100 (h100 s l)
            hsl
              round $ * 3.6 h100
              , s l
          :schema $ quote $ Fn Number Number Number (-> String) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.color-pad $ :require
          respo-ui.core :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp keyed-> keyed-element <> div
          respo.comp.space :refer $ space-x
          |copy-text-to-clipboard :default copy!
          js-ffi.contract :refer $ expect-bool
          respo.hooks :refer $ use-state
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control!)
            let
                store $ :store reel
                states $ bind-states-value-op store.:states $ fn (cursor next-state)
                  app.schema/Op :states cursor $ decode-map-as next-state $ Map Tag Bool
                color store.:color
              div
                {} $ :style $ .merge ui/center ui/fullscreen
                  {} $ :background-color :transparent
                comp-color-pad states color
                comp-repo-entry
                comp-typed-reel (>> states :reel) reel ({}) on-control!
                comp-inspect |color color $ {} (:bottom 0) (:left 0)
          :schema $ quote $ Fn (reel.typed/State app.schema/Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-repo-entry $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-repo-entry ()
            a
              {}
                :style $ {} (:position :absolute) (:right 0) (:top 0) (:margin 8) (:font-family ui/font-fancy) (:font-size 16)
                :href |https://github.com/Memkits/color-pad
                :target |_blank
              <> "|Color Pad"
          :schema $ quote $ Fn (-> respo.schema/Component) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require (respo-ui.core :as ui)
          respo.core :refer $ defcomp >> <> div a
          reel.comp.reel :refer $ comp-typed-reel
          app.comp.color-pad :refer $ comp-color-pad
          respo.comp.inspect :refer $ comp-inspect
          respo.hooks :refer $ bind-states-value-op
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main.css) (:cdn-url |https://cos-sh.tiye.me/Memkits/color-pad/) (:cdn-folder |tiye.me:cdn/color-pad) (:title "|Color Pad") (:icon |http://cdn.tiye.me/logo/mvc-works.png) (:storage-key |color-pad) (:upload-folder |tiye.me:repo/Memkits/color-pad/)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel
            reel.typed/State :base schema/store :store schema/store :records ([]) :pointer None :stopped? false :display? false :merged? false
          :schema $ quote $ Ref (reel.typed/State schema/Op schema/Store)
        'decode-saved-store $ %{} 'CodeEntry
          :code $ quote $ defn decode-saved-store (data)
            match
              try-decode-map-as data $ Map Tag app.schema/StateValue
              (:ok tagged)
                match (get tagged :color)
                  (:some color)
                    match (get tagged :states)
                      (:some states)
                        match
                          try-decode-map-as
                            {} (:color color) (:states states)
                            , schema/Store
                          (:ok store) (Some store)
                          (:err _) None
                      (:none) None
                  (:none) None
              (:err _) None
          :schema $ quote $ Fn (Map respo.schema/CoordKey schema/StateValue)
            -> $ Option schema/Store
          :tests $ []
            %{} 'TestEntry (:name |legacy-map-save-roundtrip)
              :code $ quote $ let
                  saved $ {} (:archive-version 1)
                    :states $ {} $ :cursor ([])
                    :color $ {} (:h 7) (:s 67) (:l 84)
                assert=
                  decode-saved-store $ .unwrap $ try-parse-cirru-edn-as (format-cirru-edn saved) (Map respo.schema/CoordKey app.schema/StateValue)
                  Some $ schema/Store :states
                    {} $ :cursor $ []
                    , :color $ schema/Color :h 7 :s 67 :l 84
              :tags $ #{} :unit
            %{} 'TestEntry (:name |rejects-non-tag-archive-key)
              :code $ quote $ assert= None
                decode-saved-store $ {} (|unexpected 1)
                  :states $ {} $ :cursor ([])
                  :color $ {} (:h 7) (:s 67) (:l 84)
              :tags $ #{} :unit
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ match op
              (reel.typed/Control control) (reel.typed/apply-control app.updater/updater @*reel control)
              (app.schema/Op action)
                reel.typed/record-op app.updater/updater @*reel action (generate-id!) (js-ffi.shared/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn schema/ResolvedOp (-> Unit) (:features :io :js-ffi :state)
        'dispatch-event! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-event! (op) (dispatch! op)
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            if config/dev? $ calcit.js/load-console-formatter!
            if ssr? $ realize-ssr! (mount-target) (comp-container @*reel on-control!) dispatch-event!
            render-app!
            listen-devtools-toggle! |a $ fn () $ on-control! (reel.typed/Control :toggle)
            let
                restored? $ match
                  storage-get $ .unwrap-or (get config/site :storage-key) |color-pad
                  (:some raw)
                    match
                      try-parse-cirru-edn-as raw $ Map respo.schema/CoordKey app.schema/StateValue
                      (:ok parsed)
                        match (decode-saved-store parsed)
                          (:some restored)
                            do
                              dispatch! $ schema/Op :hydrate-storage restored
                              , true
                          (:none)
                            do (println |Storage-shape-invalid:-automatic-save-paused) false
                      (:err message)
                        do (println |Storage-migration-failed: message) false
                  (:none) true
              when restored?
                add-event-listener! |beforeunload $ fn (_) (persist-storage!)
                repeat! 60 persist-storage!
            println "|App started."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            .unwrap $ respo.ffi.browser/query-selector |.app
          :schema $ quote $ Fn (-> respo.dom/DomElement) (:features :js-ffi)
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control) (dispatch! control)
          :schema $ quote $ Fn reel.typed/Control (-> Unit) (:features :io :state)
        'persist-storage! $ %{} 'CodeEntry
          :code $ quote $ defn persist-storage! ()
            storage-set!
              .unwrap-or (get config/site :storage-key) |color-pad
              format-cirru-edn $ let
                  store $ :store @*reel
                  color store.:color
                {} (:states store.:states)
                  :color $ {} (:h color.:h) (:s color.:s) (:l color.:l)
          :schema $ quote $ Fn (-> Unit) (:features :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (clear-cache!)
            reset! *reel $ reel.typed/refresh app.updater/updater @*reel schema/store
            render-app!
            println "|Code updated."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel on-control!
              , dispatch-event!
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'repeat! $ %{} 'CodeEntry
          :code $ quote $ defn repeat! (duration cb)
            js-ffi.browser/set-interval! cb $ * 1000 duration
            , &unit
          :schema $ quote $ Fn Number
            Fn (-> Unit) (:features :state)
            -> Unit
            :features :js-ffi
        'ssr? $ %{} 'CodeEntry
          :code $ quote $ def ssr?
            .some? $ js-ffi.browser/query-selector |meta.respo-ssr
          :schema $ quote Bool
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache! realize-ssr!
          app.comp.container :refer $ comp-container
          app.schema :as schema
          reel.util :refer $ listen-devtools-toggle!
          app.config :as config
          js-ffi.browser :refer $ storage-get storage-set! add-event-listener!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Channel $ %{} 'CodeEntry
          :code $ quote $ defenum Channel (:h) (:s) (:l)
          :schema $ quote EnumDef
        'Color $ %{} 'CodeEntry
          :code $ quote $ defstruct Color (:h Number) (:s Number) (:l Number)
          :schema $ quote StructDef
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map Tag Bool)
            :color app.schema/Channel Number
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'ResolvedOp $ %{} 'CodeEntry
          :code $ quote $ defunion ResolvedOp app.schema/Op reel.typed/Control
          :schema $ quote UnionDef
        'StateValue $ %{} 'CodeEntry
          :code $ quote $ defunion StateValue Bool Number String Tag (List respo.schema/CoordKey) (Map respo.schema/CoordKey app.schema/StateValue)
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :states $ Map respo.schema/CoordKey app.schema/StateValue
            :color app.schema/Color
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states ({}) :color $ Color :h 67 :s 67 :l 84
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:states cursor data)
                app.schema/Store :states
                  decode-map-as
                    respo.cursor/update-state-tree (:states store) cursor data
                    Map respo.schema/CoordKey app.schema/StateValue
                  , :color $ :color store
              (:color channel value)
                app.schema/Store :states (:states store) :color $ match channel
                  (:h)
                    app.schema/Color :h value :s
                      :s $ :color store
                      , :l $ :l $ :color store
                  (:s)
                    app.schema/Color :h
                      :h $ :color store
                      , :s value :l $ :l $ :color store
                  (:l)
                    app.schema/Color :h
                      :h $ :color store
                      , :s
                        :s $ :color store
                        , :l value
              (:hydrate-storage data) data
              _ store
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
          :tests $ []
            %{} 'TestEntry (:name |color-channel)
              :code $ quote $ let
                  updated $ updater app.schema/store
                    app.schema/Op :color (app.schema/Channel :h) 42
                    , |test 0
                assert= 42 $ :h $ :color updated
              :tags $ #{} :unit
            %{} 'TestEntry (:name |states-root)
              :code $ quote $ let
                  updated $ updater app.schema/store
                    app.schema/Op :states ([])
                      {} $ :hint? true
                    , |test 0
                assert=
                  Some $ {} $ :hint? true
                  respo.cursor/get-state-at (:states updated) ([] :data)
              :tags $ #{} :unit
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater
