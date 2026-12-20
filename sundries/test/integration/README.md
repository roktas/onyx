# Toji export integration

`toji.rb` exports four independent Graphics Imprint declarations concurrently through Sundries and the Toji 1.0.0 CLI.
It checks renderer identity, controls, profiles, page metadata, dimensions, QPDF structure, and Toji validation.
It also exports a metadata-only page with a PNG preview.
Prepared export must not load the ordinary Cairo, RSVG2, or HexaPDF export path.
Generated PDFs stay in the repository's ignored `.local/tmp/toji/` directory.

Put the Toji CLI for your platform on `PATH`. From the Onyx root, check the version and run the integration test.

```sh
direnv exec . toji --version
direnv exec . bundle exec ./sundries/test/integration/toji.rb
```

The component unit tests run with `bundle exec rake sundries:test graphics:test`.
