\version "2.26.0"
% automatically converted by musicxml2ly from -
\pointAndClickOff

%% additional definitions required by the score:
% Change the number of staff lines to `num-lines`.
%
% The argument `clef` makes the function emit a clef with the given
% name.  If `clef` contains the substring `"percussion"` or `"tab"`,
% use both even and odd staff line positions.  If set to `""`, do the
% same but don't set `Staff.clefPosition` (which means that no clef
% gets triggered).  If `clef` is set to any other value, use even
% staff line positions only and set `Staff.clefPosition`, which
% triggers a clef if its value changes.
%
% The optional argument `properties` is an alist of properties to
% control the appearance of both the staff and the clef:
%
% * `details` is a list of staff line numbers that should be
%   displayed.  An empty list suppresses any display of staff lines;
%   omitting the argument means to display all lines.
% * `staff-color` holds the color of the staff.
% * `clef-font-size` holds the font size of the clef
% * `clef-color` holds the color of the clef.
%
% \staffLines [<properties>] <clef> <num-lines>

staffLines =
#(define-music-function (properties clef num-lines)
                        ((alist? '()) string? index?)
   (let* ((details (assoc-get 'details properties #f))
          (staff-color (assoc-get 'staff-color properties #f))
          (clef-color (assoc-get 'clef-color properties #f))
          (clef-font-size (assoc-get 'clef-font-size properties #f))
          (lines (or details (iota num-lines 1)))
          (only-even-pos (not (or (equal? clef "")
                                  (string-contains clef "percussion")
                                  (string-contains clef "tab"))))
          (offset (if only-even-pos
                      (if (even? num-lines) 1 0)
                      0))
          ;; MusicXML counts staff lines from the bottom.
          (delta (- -1 num-lines offset))
          (positions (filter (lambda (x) (<= x num-lines))
                             lines))
          (positions (map (lambda (x) (+ delta (* x 2)))
                      positions)))
     #{
       \stopStaff

       #(if staff-color
            #{
              \once \override Staff.StaffSymbol.color = #staff-color
            #})
       #(if clef-color
            #{
              \once \override Staff.Clef.color = #clef-color
            #})
       #(if clef-font-size
            #{
              \once \override Staff.Clef.font-size = #clef-font-size
            #})

       #(if (equal? clef "")
            #{
              \unset Staff.middleCPosition
              \unset Staff.middleCClefPosition
              % To suppress the clef inserted by default by LilyPond at the
              % beginning of a piece.
              \once \omit Staff.Clef
            #}
            #{ \clef #clef #})

       \override Staff.StaffSymbol.line-positions = #positions

       \applyContext
       #(lambda (ctx)
          (let* ((c (ly:context-find ctx 'Staff))
                 (clef-p (ly:context-property c 'clefPosition))
                 (middle-c-p (ly:context-property c 'middleCPosition))
                 (middle-c-clef-p (ly:context-property c 'middleCClefPosition))
                 (use-offset (not (string-contains clef "percussion")))
                 (delta (+ delta (if use-offset 6 0))))
            (when only-even-pos
              (ly:context-set-property! c 'clefPosition (+ clef-p delta))
              (ly:context-set-property! c 'forceClef #t))
            (ly:context-set-property! c 'middleCPosition (+ middle-c-p delta))
            (ly:context-set-property! c 'middleCClefPosition
                                      (+ middle-c-clef-p delta))))
       \startStaff
     #}))

D = \tweak Stem.direction #DOWN \etc
U = \tweak Stem.direction #UP \etc


\header {
  title = \markup \normal-text \normalsize \fontsize #9.258 "3. Jingle Bells"
  subtitle = \markup \normal-text \normalsize \fontsize #3 "Saxofones"
  composer = \markup \normal-text \normalsize \fontsize #0.037
  "Arr. por Rubens Silva"
  copyright = \markup \normal-text \normalsize \fontsize #-0.727
  "Rubens Silva 2026"
  "work-title" = "3. Jingle Bells"
  "id: copyright" = "Rubens Silva 2026"
  "id: composer" = "Arr. por Rubens Silva"
  "id: arranger" = \markup \column {
    \line { "Arr. por Rubens Silva" }
    \line { "(Saxofones)" }
  }
  "id: encoding-date" = "2026-12-08"
  "id: encoder" = "Rubão"
  "id: encoding-description" = "Sibelius / MusicXML 3.0"
}
#(set-global-staff-size 19.916929133858268)
\paper {
  paper-width = 21.0\cm
  paper-height = 29.7\cm
  top-margin = 1.26\cm
  bottom-margin = 1.26\cm
  left-margin = 1.26\cm
  right-margin = 1.26\cm
  system-system-spacing.basic-distance = 13.2
  indent = 2.02\cm
}
\layout {
  \context {
    \Staff
    printKeyCancellation = ##f
    explicitKeySignatureVisibility = #end-of-line-invisible
    \override TimeSignature.break-visibility = #end-of-line-invisible
  }
  \context {
    \Score
    doubleRepeatBarType = ":|.|:"
    autoBeaming = ##f
  }
}
PartPOneVoiceOne = \relative c' {
  \repeat volta 2 {
    \staffLines "treble" 0 \time 6/8 \key c \major \pageBreak R1*3/4 | % 1
    R1*3/4 | % 2
    R1*3/4 | % 3
    R1*3/4 | % 4
    R1*3/4 | % 5
    R1*3/4 | % 6
    \break R1*3/4 | % 7
    R1*3/4 | % 8
    R1*3/4 | % 9

    \barNumberCheck #10
    R1*3/4 | % 10
    R1*3/4 | % 11
    R1*3/4 | % 12
    R1*3/4 | % 13
    \break R1*3/4 | % 14
    R1*3/4 | % 15
    R1*3/4 | % 16
    R1*3/4 | % 17
    R1*3/4 | % 18
    R1*3/4 | % 19

    \barNumberCheck #20
    R1*3/4 | % 20
    \break R1*3/4 | % 21
    R1*3/4 | % 22
    R1*3/4 | % 23
    R1*3/4 | % 24
  }
  R1*3/4 | % 25
  R1*3/4 | % 26
  \break R1*3/4 | % 27
  R1*3/4 | % 28
  R1*3/4 | % 29

  \barNumberCheck #30
  R1*3/4 | % 30
  R1*3/4 | % 31
  \pageBreak R1*3/4 | % 32
  R1*3/4 | % 33
  R1*3/4 | % 34
  R1*3/4 | % 35
  \break R1*3/4 | % 36
  R1*3/4 | % 37
  R1*3/4 | % 38
  R1*3/4 | % 39

  \barNumberCheck #40
  R1*3/4 \bar "|."
  \pageBreak \time 3/4 \key c \major R1*3/4 | % 1
  R1*3/4 | % 2
  R1*3/4 | % 3
  R1*3/4 | % 4
  R1*3/4 | % 5
  R1*3/4 | % 6
  R1*3/4 | % 7
  R1*3/4 | % 8
  \break R1*3/4 | % 9

  \barNumberCheck #10
  R1*3/4 | % 10
  R1*3/4 | % 11
  R1*3/4 | % 12
  R1*3/4 | % 13
  R1*3/4 | % 14
  R1*3/4 | % 15
  R1*3/4 | % 16
  \break R1*3/4 | % 17
  R1*3/4 | % 18
  R1*3/4 | % 19

  \barNumberCheck #20
  R1*3/4 | % 20
  R1*3/4 | % 21
  R1*3/4 | % 22
  R1*3/4 | % 23
  R1*3/4 \bar "|."
  \pageBreak \time 2/4 \key c \major R1*1/2 | % 1
  R1*1/2 | % 2
  R1*1/2 | % 3
  R1*1/2 | % 4
  R1*1/2 | % 5
  R1*1/2 | % 6
  R1*1/2 | % 7
  R1*1/2 | % 8
  R1*1/2 | % 9

  \barNumberCheck #10
  \break R1*1/2 | % 10
  R1*1/2 | % 11
  R1*1/2 | % 12
  R1*1/2 | % 13
  R1*1/2 | % 14
  R1*1/2 | % 15
  R1*1/2 | % 16
  R1*1/2 \bar "||"
  \break R1*1/2 | % 18
  R1*1/2 | % 19

  \barNumberCheck #20
  R1*1/2 | % 20
  R1*1/2 | % 21
  R1*1/2 | % 22
  R1*1/2 | % 23
  R1*1/2 | % 24
  R1*1/2 | % 25
  \break R1*1/2 | % 26
  R1*1/2 | % 27
  R1*1/2 | % 28
  R1*1/2 | % 29

  \barNumberCheck #30
  R1*1/2 | % 30
  R1*1/2 | % 31
  R1*1/2 | % 32
  R1*1/2 \bar "|."
}

PartPOneVoiceOneChords = \chordmode {
  \repeat volta 2 {
    s2. | % 1
    c1*3/4 | % 2
    s2. | % 3
    d1*3/4:m | % 4
    s2. | % 5
    g1*3/4 | % 6
    s2. | % 7
    c1*3/4 | % 8
    c1*3/4:7 | % 9

    \barNumberCheck #10
    f1*3/4 | % 10
    s2. | % 11
    g1*3/4:m | % 12
    s2. | % 13
    c1*3/4:7 | % 14
    s2. | % 15
    f1*3/4 | % 16
    f1*3/4:7 | % 17
    bes1*3/4 | % 18
    s2. | % 19

    \barNumberCheck #20
    c1*3/4 | % 20
    s2. | % 21
    g1*3/4:m | % 22
    bes1*3/4 | % 23
    c1*3/4:7 }
  f1*3/4 | % 25
  c1*3/4 | % 26
  s2. | % 27
  d1*3/4:m | % 28
  s2. | % 29

  \barNumberCheck #30
  g1*3/4 | % 30
  s2. | % 31
  c1*3/4 | % 32
  c1*3/4:7 | % 33
  f1*3/4 | % 34
  s2. | % 35
  g1*3/4:m | % 36
  s2. | % 37
  c1*3/4:7 | % 38
  s2. | % 39

  \barNumberCheck #40
  f1*3/4 \bar "|."
  f1*3/4 s2. s2. s2. c1*3/4 s2. f1*3/4 s2. bes1*3/4 s2. f1*3/4 s2. bes1*3/4 s2.
  f1*3/4 s2. c1*3/4 s2. f1*3/4 s2. s2. c1*3/4 f1*3/4 s2. \bar "|."
  s2 c1*1/2 s2 s2 d1*1/2:m s2 g1*1/2 s2 c1*1/2 s2 s2 s2 d1*1/2:m s2 g1*1/2 s2
  c1*1/2 \bar "||"
  c1*1/2 s2 s2 s2 d1*1/2:m c1*1/2 g1*1/2 s2 c1*1/2 s2 s2 s2 d1*1/2:m c1*1/2
  g1*1/2 c1*1/2 \bar "|."
}

PartPTwoVoiceOne = \relative e' {
  \repeat volta 2 {
    \clef "treble" \time 6/8 \key a \major \transposition es \pageBreak s4 \U e8
    \D a8 [ \D b8 \D cis8 ] | % 1
    \U a2. | % 2
    r4 \U a8 \D a8 [ \D b8 \D cis8 ] | % 3
    \D b2. | % 4
    R1*3/4 | % 5
    R1*3/4 | % 6
    \tag #'grade \break r4 \U e,8 \D cis'8 [ \D e8 \D cis8 ] | % 7
    \U a2. | % 8
    r4 \U a8 \D fis'8 [ \D fis8 \D fis8 ] | % 9

    \barNumberCheck #10
    \D d2. | % 10
    R1*3/4 | % 11
    R1*3/4 | % 12
    r4 \D b8 \D e8 [ \D fis8 \D g8 ] \tag #'grade \break | % 13
    \D fis8 [ \D e8 ^~ ] \D e2 | % 14
    r4 \U a,8 \D fis'8 [ \D a8 \D fis8 ] | % 15
    \D d2. | % 16
    r4 \D d8 \D d8 [ \D cis8 \D d8 ] | % 17
    \D g2. | % 18
    r4 \D g8 \D g8 [ \D a8 \D b8 ] | % 19

    \barNumberCheck #20
    \D a2. \tag #'grade \break | % 20
    r4 \D a8 \D a8 [ \D g8 \D fis8 ] | % 21
    \D fis8 \D e4 ^~ \D e4. | % 22
    r4 \D e8 \D e8 [ \D d8 \D b8 ] | % 23
    \D d2. }
  | % 24
  R1*3/4 | % 25
  r8 \D cis16 [ \D b16 \D cis8 ] r8 \U b16 [ \U a16 \U b8 ] \tag #'grade \break | % 26
  r8 \D d16 [ \D cis16 \D d8 ] r8 \D cis16 [ \D b16 \D cis8 ] | % 27
  r8 \D d16 [ \D cis16 \D d8 ] r8 \D cis16 [ \D b16 \D cis8 ] | % 28
  r8 \D e16 [ \D d16 \D e8 ] r8 \D d16 [ \D cis16 \D d8 ] | % 29

  \barNumberCheck #30
  \D e8 [ \D e8 \D e8 ] \D e8 [ \D e8 \D e8 ] | % 30
  \D e8 [ \D a8 \D cis,8 ] \D d8 [ \D e8 \D c16 ^( \D b16 ] \pageBreak | % 31
  \U a16 ) r16 \D cis!16 [ \D b16 \D cis8 ] r8 \U b16 [ \U a16 \U b8 ] | % 32
  r8 \D d16 [ \D cis16 \D d8 ] \D cis8 [ \D d8 \D e8 ] | % 33
  \D fis8 [ \D fis8 \D fis8 ] \D e8 [ \D e8 \D e8 ] | % 34
  \D g8 [ \D g8 \D g8 ] \D fis8 [ \D g8 \D a8 ] \tag #'grade \break | % 35
  \D g8 [ \D g8 \D g8 ] \D fis8 [ \D fis8 \D fis8 ] | % 36
  \D a8 [ \D a8 \D a8 ] \D g4. | % 37
  \D fis4. \D e4. | % 38
  \D g2. | % 39

  \barNumberCheck #40
  \D fis2. \bar "|."
  \pageBreak \set Score.currentBarNumber = #1 \time 3/4 \key
  d \major \U a,4. \D b8 \U a4 \U fis2. \U a4. \D b8 \U a4 \U fis2. \D e'2 \D e4
  \D cis2. \D d2 \D d4 \U a2. \tag #'grade \break \D b2 \D b4 \D d4. \D cis8 \D b4 \U a4. \D
  b8 \U a4 \U fis2. \D b2 \D b4 \D d4. \D cis8 \D b4 \U a4. \D b8 \U a4 \U fis2.
  \tag #'grade \break \D e'2 \D e4 \D g4. \D e8 \D cis4 \D d2. \D fis2. \D d4. \D d8 \D d4 \D
  cis4. \D cis8 \D cis4 \D d2. ^~ \D d2. \bar "|."
  \pageBreak \set Score.currentBarNumber = #1 \time 2/4 \key a \major s4. \U e,16 [ \U e16 ] \U e8 [ \U cis'8 ]
  \U b8 [ \U a8 ] \U e4. \U e16 [ \U e16 ] \U e8 [ \U cis'8 ] \U b8 [ \U a8 ] \U
  fis4. \U fis16 [ \U fis16 ] \U fis8 [ \U d'8 ] \D cis8 [ \D b8 ] \U gis4. \D
  e'8 \D fis8 [ \D e8 ] \D d8 [ \D b8 ] \D cis4. \U e,16 [ \U e16 ] \tag #'grade \break \U e8
  [ \U cis'8 ] \U b8 [ \U a8 ] \U e4. \U e16 [ \U e16 ] \U e8 [ \U cis'8 ] \U b8
  [ \U a8 ] \U fis4. \U fis16 [ \U fis16 ] \U fis8 [ \U d'8 ] \D cis8 [ \D b8 ]
  \D e8 [ \D e8 ] \D e8 [ \D e8 ] \D fis8 [ \D e8 ] \D d8 [ \D b8 ] \U a4 \D e'4
  -. \bar "||"
  \tag #'grade \break \D cis8 [ \D cis8 ] \D cis4 \D cis8 [ \D cis8 ] \D cis4 \D cis8 [ \D e8
  ] \U a,8 [ \U b8 ] \D cis2 \D d8 [ \D d8 ] \D d8. [ \D d16 ] \D d8 [ \D cis8 ]
  \D cis8. [ \D cis16 ] \D cis8 [ \D b8 ] \D b8 [ \D cis8 ] \D b4 \D e4 -.
  \tag #'grade \break \D cis8 [ \D cis8 ] \D cis4 \D cis8 [ \D cis8 ] \D cis4 \D cis8 [ \D e8
  ] \U a,8 [ \U b8 ] \D cis2 \D d8 [ \D d8 ] \D d8. [ \D d16 ] \D d8 [ \D cis8 ]
  \D cis8. [ \D cis16 ] \D e8 [ \D e8 ] \D d8 [ \D b8 ] \U a2 \bar "|."
}

PartPThreeVoiceOne = \relative b' {
  \repeat volta 2 {
    \clef "treble" \time 6/8 \key d \major \transposition bes, \pageBreak R1*3/4
    | % 1
    R1*3/4 | % 2
    R1*3/4 | % 3
    R1*3/4 | % 4
    r4 \D b8 \D e8 [ \D fis8 \D g8 ] | % 5
    \D fis8 \D e4 ^~ \D e4. \tag #'grade \break | % 6
    r4 \D cis8 \D fis8 [ \D fis8 \D fis8 ] | % 7
    \D fis2. | % 8
    R1*3/4 | % 9

    \barNumberCheck #10
    R1*3/4 | % 10
    r4 \D g8 \D g8 [ \D a8 \D b8 ] | % 11
    \D a2. | % 12
    r4 \D e8 \D e8 [ \D e8 \D e8 ] \tag #'grade \break | % 13
    \D e8 [ \D fis8 ^~ ] \U fis4. \D f16 ^( [ \D e16 ] | % 14
    \D d8 ) r8 \D fis!8 \D b8 [ \D b8 \D b8 ] | % 15
    \D b2. | % 16
    r4 \D g8 \D g8 [ \D fis8 \D g8 ] | % 17
    \D g2. | % 18
    r4 \D c8 \D c8 [ \D b8 \D c8 ] | % 19

    \barNumberCheck #20
    \D a4. \D c4. \tag #'grade \break | % 20
    \D d8 [ \D c8 \D b8 ] \D b8 [ \D a8 \D g8 ] | % 21
    \D g8 \D a4 r8 \U a,8 [ \U b8 ] | % 22
    \D c4 \D c8 \D c8 [ \D b8 \D a8 ] | % 23
    \D b2. }
  | % 24
  R1*3/4 | % 25
  \D d4. \D cis4. \tag #'grade \break | % 26
  \D e4. \D d4. | % 27
  \D e4. \D dis4. | % 28
  \D fis4. \D e4. | % 29

  \barNumberCheck #30
  \D d4. \D cis4. | % 30
  \D b4. \D cis4. \pageBreak | % 31
  \D d4. \D cis4. | % 32
  \D e4. \D d4. | % 33
  \D g4. \D fis4. | % 34
  \D a4. \D g4. \tag #'grade \break | % 35
  \D a4. \D gis4. | % 36
  \D b4. \D a4. | % 37
  \D g4. \D fis4. | % 38
  \D e4. \D fis4. | % 39

  \barNumberCheck #40
  \D g2. \bar "|."
  \pageBreak \set Score.currentBarNumber = #1 \time 3/4 \key
  g \major R1*3/4 | % 1
  R1*3/4 | % 2
  R1*3/4 | % 3
  R1*3/4 | % 4
  \D fis2 \D fis4 \D d2. \D d2 \D d4 \D b2. \tag #'grade \break r4 \D c4 \D c4 r4 \D c4 \D c4
  \D b4. \D c8 \D b4 \U g4 \U a4 \D b4 r4 \D c4 \D c4 r4 \D c4 \D c4 \D b4. \D c8
  \D b4 \U g2. \tag #'grade \break \D fis'4 \D fis4 \D fis4 \D fis4 \D fis4 \D fis4 \D g4. \D
  b8 \D e,8 [ \D fis8 ] \D g2. \D g4. \D e8 \D b4 \D d4. \D c8 \U a4 \U g4. \D b8
  \D d4 \U g,2. \bar "|."
  \pageBreak \set Score.currentBarNumber = #1 \time 2/4 \key d \major R1*1/2 | % 1
  R1*1/2 | % 2
  r8 \U a8 \U a4 R1*1/2 | % 4
  r8 \D b8 \D b4 R1*1/2 | % 6
  r8 \D cis8 \D cis8 [ \D cis8 ] \D d8 [ \D cis8 ] \U b8 [ \U a8 ] \D d8 [ \D d8
  ] \D d8 r8 \tag #'grade \break R1*1/2 | % 10
  r8 \U a8 \U a4 R1*1/2 | % 12
  r8 \D b8 \D b4 R1*1/2 | % 14
  r8 \D cis8 \D cis8 [ \D cis8 ] \D d8 [ \D cis8 ] \U b8 [ \U a8 ] \D d4 \U a4
  -. \bar "||"
  \tag #'grade \break \D d8 [ \D d8 ] \D d4 \D d8 [ \D d8 ] \D d4 \D d8 [ \D d8 ] \D d8 [ \D
  d8 ] \D d2 r8 \D e8 \D e8 [ \D e8 ] r8 \D d8 \D d8 [ \D d8 ] \D d8 [ \D cis8 ]
  \D cis8 [ \D d8 ] \D cis4 \U a4 -. \tag #'grade \break \D d8 [ \D d8 ] \D d4 \D d8 [ \D d8
  ] \D d4 \D d8 [ \D d8 ] \D d8 [ \D d8 ] \D d2 r8 \D e8 \D e8 [ \D e8 ] r8 \D d8
  \D d8 [ \D d8 ] \U a8 [ \U a8 ] \D b8 [ \D cis8 ] \D d8 [ \D a8 ] \D d4 \bar
  "|."
}


% ============================================================
%  GRADE (todos os instrumentos)  ->  arquivo "...-grade.pdf"
% ============================================================
\book {
  \bookOutputSuffix "grade"
  \score {
    <<
      \context ChordNames = "PartPOneVoiceOneChords" {
        \PartPOneVoiceOneChords
      }
      \new StaffGroup <<
        \new Staff = "P2" <<
          \set Staff.instrumentName = \markup \concat { "Saxofone alto" }
          \context Staff <<
            \override Staff.BarLine.allow-span-bar = ##f
            \mergeDifferentlyDottedOn
            \mergeDifferentlyHeadedOn
            \context Voice = "PartPTwoVoiceOne" {
              \PartPTwoVoiceOne
            }
          >>
        >>
        \new Staff = "P3" <<
          \set Staff.instrumentName = \markup \concat { "Saxofone tenor" }
          \context Staff <<
            \override Staff.BarLine.allow-span-bar = ##f
            \mergeDifferentlyDottedOn
            \mergeDifferentlyHeadedOn
            \context Voice = "PartPThreeVoiceOne" {
              \PartPThreeVoiceOne
            }
          >>
        >>
      >>
    >>
    \layout {}
  }
}

% ============================================================
%  PARTE DO SAXOFONE ALTO  ->  arquivo "...-sax-alto.pdf"
% ============================================================
\book {
  \bookOutputSuffix "sax-alto"
  \header { instrument = "Saxofone alto" }
  \paper { indent = 0\cm }
  \score {
    \new Staff {
      \compressMMRests
      \removeWithTag #'grade \PartPTwoVoiceOne
    }
    \layout {}
  }
}

% ============================================================
%  PARTE DO SAXOFONE TENOR  ->  arquivo "...-sax-tenor.pdf"
% ============================================================
\book {
  \bookOutputSuffix "sax-tenor"
  \header { instrument = "Saxofone tenor" }
  \paper { indent = 0\cm }
  \score {
    \new Staff {
      \compressMMRests
      \removeWithTag #'grade \PartPThreeVoiceOne
    }
    \layout {}
  }
}