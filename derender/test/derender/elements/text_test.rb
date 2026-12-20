# frozen_string_literal: true

require_relative "../../test_helper"

module Onyx
  module Derender
    module Elements
      class TextTest < Minitest::Test
        def test_text_element_preserves_inline_text_and_tspan
          expected = <<~ONYX
            text do
              _ "You are"
              tspan "not", "font-weight": "bold"
              _ "a banana"
            end
          ONYX

          svg = <<~SVG
            <text>
              You are
              <tspan font-weight="bold">not</tspan>
              a banana
            </text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          assert_equal(expected, actual)
        end

        def test_text_child_preserves_inline_boundary_spaces
          svg = <<~SVG
            <text>A <tspan>B</tspan> C</text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "" do
              _ "A "
              tspan "B"
              _ " C"
            end
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_child_preserves_tabs_and_boundary_spaces
          svg = "<text> A\n<tspan>B</tspan>\tC </text>"

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text do
              _ " A"
              tspan "B"
              _ "\\tC "
            end
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_child_strips_crlf_indentation
          svg = "<text> A\r\n  <tspan>B</tspan>\r\n C </text>"

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text do
              _ " A"
              tspan "B"
              _ "C "
            end
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_child_preserves_inline_space_between_elements
          svg = <<~SVG
            <text><tspan>A</tspan> <tspan>B</tspan></text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "" do
              tspan "A"
              _ " "
              tspan "B"
            end
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_element_decompiles_plain_content
          svg = <<~SVG
            <text>You are</text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "You are"
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_element_evaluates_plain_content
          svg = <<~SVG
            <text>You are</text>
          SVG
            .chomp

          actual = Derender.evaluate(svg, SVG(:minimal)).Render()

          assert_equal("<text>You are</text>", actual)
        end

        def test_text_element_preserves_xml_space_content
          svg = <<~SVG
            <text xml:space="preserve">  a   b  </text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "  a   b  ", "xml:space": "preserve"
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_child_preserves_xml_space_content
          svg = <<~SVG
            <text xml:space="preserve">  You <tspan>are</tspan> here  </text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "", "xml:space": "preserve" do
              _ "  You "
              tspan "are"
              _ " here  "
            end
          ONYX

          assert_equal(expected, actual)
        end

        def test_text_child_preserves_blank_nodes
          svg = <<~SVG
            <text xml:space="preserve">  <tspan>x</tspan>  </text>
          SVG
            .chomp

          actual = Derender.derender(svg)

          expected = <<~ONYX
            text "", "xml:space": "preserve" do
              _ "  "
              tspan "x"
              _ "  "
            end
          ONYX

          assert_equal(expected, actual)
        end
      end
    end
  end
end
