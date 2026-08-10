$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if (-not (Test-Path (Join-Path $root "index.html"))) {
  $root = "c:\Users\mahav\OneDrive\Desktop\Repos\example_backup"
}

$htmlFiles = Get-ChildItem -Path $root -Filter "*.html" -File

$textReplacements = [ordered]@{
  "Veridian Collective | Brand &amp; Digital Experience Studio" = "NDV Steel Detailing Solutions | Structural, Rebar &amp; BIM Detailing"
  "Veridian Collective | Brand & Digital Experience Studio" = "NDV Steel Detailing Solutions | Structural, Rebar &amp; BIM Detailing"
  "Veridian Collective - Brand, Design & Digital Studio" = "NDV Steel Detailing Solutions - Steel Detailing Services"
  "Veridian Collective is a brand and digital experience studio helping growth-stage companies with strategy, design, content, and custom web products." = "NDV Steel Detailing Solutions delivers structural steel detailing, rebar detailing, BIM coordination, connection design, and material takeoff support."
  "brand studio, UX design, web development, content marketing, digital agency, product design, San Francisco" = "steel detailing, structural steel, rebar detailing, BIM coordination, connection design, material takeoff, miscellaneous steel"
  "We craft distinctive brands, intuitive digital products, and campaigns that turn attention into lasting customer relationships." = "Accurate steel detailing and coordination support for fabricators, contractors, and project teams."
  "Veridian Collective" = "NDV Steel Detailing Solutions"
  "About Veridian" = "About NDV"
  "hello@veridiancollective.com" = "hello@ndvsteeldetailing.com"
  "careers@veridiancollective.com" = "careers@ndvsteeldetailing.com"
  "studio@veridiancollective.com" = "hello@ndvsteeldetailing.com"
  "https://www.veridiancollective.com" = "https://www.ndvsteeldetailing.com"
  "+1 (415) 555-0198" = "+91 00000 00000"
  "220 Market Street, Suite 400, San Francisco, CA 94105, USA" = "India"
  "Brand Strategy &amp; Identity" = "Connection Design"
  "Brand Strategy & Identity" = "Connection Design"
  "UX &amp; Product Design" = "Structural Steel Detailing"
  "UX & Product Design" = "Structural Steel Detailing"
  "Content &amp; Campaign Studio" = "Estimation &amp; Material Takeoff"
  "Content & Campaign Studio" = "Estimation & Material Takeoff"
  "Web &amp; Platform Development" = "BIM Coordination"
  "Web & Platform Development" = "BIM Coordination"
  "SEO &amp; Growth Marketing" = "Rebar Detailing"
  "SEO & Growth Marketing" = "Rebar Detailing"
  "Creative Retainer Programs" = "Miscellaneous Steel Detailing"
  "Strategy Design" = "Connection Design"
  "Brand Strategy" = "Connection Design"
  "Financial Planning" = "Estimation & Takeoff"
  "Creative Retainers" = "Miscellaneous Steel Detailing"
  "Welcome to Veridian" = "Welcome to NDV"
  "VERIDIAN" = "NDV"
  "COLLECTIVE" = "STEEL DETAILING SOLUTIONS"
  "BOLD IDEAS. <span>BEAUTIFUL EXECUTION.</span>" = "ACCURATE DRAWINGS. <span>ON-TIME DELIVERY.</span>"
  "Veridian Collective is an independent studio partnering with founders and marketing leaders on brand systems, digital products, and launch campaigns. We translate ambitious ideas into cohesive experiences your customers remember—and return to." = "NDV Steel Detailing Solutions supports fabricators, contractors, and engineering teams with precise shop drawings, connection detailing, BIM-ready coordination, and dependable production support."
  "Veridian Collective brings senior strategists, designers, and engineers together so you get one team from first workshop to launch." = "NDV combines detailing experience, coordination discipline, and fabrication awareness so your team gets dependable output from kickoff to release."
  "Veridian Collective is a brand and digital studio for teams who want sharper positioning, better products, and campaigns that perform. We combine strategy, design, and engineering under one roof." = "NDV Steel Detailing Solutions provides accurate structural steel, rebar, BIM, and miscellaneous steel detailing services for fabrication and construction teams."
  "NDV Steel Detailing Solutions is a brand and digital studio for teams who want sharper positioning, better products, and campaigns that perform. We combine strategy, design, and engineering under one roof." = "NDV Steel Detailing Solutions provides accurate structural steel, rebar, BIM, and miscellaneous steel detailing services for fabrication and construction teams."
  "Studio-crafted solutions for brands ready to stand out and scale." = "Detailing workflows tailored for structural, rebar, and misc steel projects."
  "Delivering clarity, reliability, and results in every engagement we undertake." = "Delivering clarity, reliability, and precision on every project package we produce."
  "Request a Consultation" = "Request a Quote"
  "Fill the form and our team will get back to you." = "Send your project details and we’ll respond with the right detailing support."
  "© 2026 Veridian Collective. All Rights Reserved." = "© 2026 NDV Steel Detailing Solutions. All Rights Reserved."
  "Contact Veridian Collective" = "Contact NDV Steel Detailing Solutions"
  "Veridian Studio Team" = "NDV Steel Detailing Team"
  "Bluegrid Structural Steel Detailing Services" = "NDV Steel Detailing Solutions"
  "Brand Strategy and Stamping" = "Connection design detail sheet"
  "assets/img/logo.svg" = "assets/img/logo.png"
}

$imageReplacements = [ordered]@{
  "assets/img/about-us.jpg" = "https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=900&q=80"
  "assets/img/contact-bluegrid.jpg" = "https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=900&q=80"
  "assets/img/services/1.jpg" = "https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/2.jpg" = "https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/3.jpg" = "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/4.jpg" = "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/5.jpg" = "https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/6.jpg" = "https://images.unsplash.com/photo-1553877522-43269d4ea984?auto=format&fit=crop&w=600&q=80"
  "assets/img/service-img/1.jpg" = "https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/2.jpg" = "https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/3.jpg" = "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/4.jpg" = "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/5.jpg" = "https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/6.jpg" = "https://images.unsplash.com/photo-1553877522-43269d4ea984?auto=format&fit=crop&w=900&q=80"
  "assets/img/slider-img/1.jpg" = "https://images.unsplash.com/photo-1504307651254-35680f356dfd?auto=format&fit=crop&w=1920&q=80"
  "assets/img/slider-img/2.jpg" = "https://images.unsplash.com/photo-1517048676732-d65bc937f952?auto=format&fit=crop&w=1920&q=80"
  "assets/img/slider-img/3.jpg" = "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=1920&q=80"
}

foreach ($file in $htmlFiles) {
  $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
  foreach ($key in $textReplacements.Keys) {
    $content = $content.Replace($key, $textReplacements[$key])
  }
  foreach ($key in $imageReplacements.Keys) {
    $content = $content.Replace($key, $imageReplacements[$key])
  }
  $pageTitle = switch ($file.BaseName) {
    "about" { "NDV Steel Detailing Solutions | About Us" }
    "bim" { "NDV Steel Detailing Solutions | BIM Coordination" }
    "connection-design" { "NDV Steel Detailing Solutions | Connection Design" }
    "contact" { "NDV Steel Detailing Solutions | Contact" }
    "estimation-material" { "NDV Steel Detailing Solutions | Estimation & Material Takeoff" }
    "index" { "NDV Steel Detailing Solutions | Structural, Rebar & BIM Detailing" }
    "misc-steel-detailing" { "NDV Steel Detailing Solutions | Miscellaneous Steel Detailing" }
    "projects" { "NDV Steel Detailing Solutions | Project Gallery" }
    "rebar-detailing" { "NDV Steel Detailing Solutions | Rebar Detailing" }
    "services" { "NDV Steel Detailing Solutions | Our Services" }
    "structural-steel-detailing" { "NDV Steel Detailing Solutions | Structural Steel Detailing" }
    default { "NDV Steel Detailing Solutions | Structural, Rebar & BIM Detailing" }
  }
  $content = $content.Replace("NDV Steel Detailing Solutions | Structural, Rebar &amp; BIM Detailing", $pageTitle.Replace("&", "&amp;"))
  if ($content -notmatch 'assets/js/vercel-analytics\.js') {
    $analyticsTag = '<script defer src="assets/js/vercel-analytics.js"></script>'
    $content = $content.Replace('</body>', $analyticsTag + "`r`n</body>")
  }
  $content = [regex]::Replace($content, 'linear-gradient\([^\)]*\)', '#f2c21a')
  $content = $content.Replace('background: #f2c21a, rgba(0,0,0,0.3));', 'background: #f2c21a;')
  $content = [regex]::Replace($content, 'background:#f2c21a,\s*transparent\s*\);', 'background:#f2c21a;')
  Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

$stylePath = Join-Path $root "assets/css/style.css"
if (Test-Path $stylePath) {
  $styleContent = Get-Content -Path $stylePath -Raw -Encoding UTF8
  $styleContent = [regex]::Replace($styleContent, 'linear-gradient\([^\)]*\)', '#f2c21a')
  Set-Content -Path $stylePath -Value $styleContent -Encoding UTF8 -NoNewline
}

Write-Host "Rebrand applied to $($htmlFiles.Count) HTML files in $root"
