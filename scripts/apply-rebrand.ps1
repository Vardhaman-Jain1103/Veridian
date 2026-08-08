$root = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
if (-not (Test-Path (Join-Path $root "index.html"))) {
  $root = "c:\Users\mahav\OneDrive\Desktop\Repos\example_backup"
}

$htmlFiles = Get-ChildItem -Path $root -Filter "*.html" -File

$textReplacements = [ordered]@{
  "Amberstone Consulting | Operations & Process Consulting Company India" = "Veridian Collective | Brand & Digital Experience Studio"
  "Amberstone Consulting | Operations &amp; Process Consulting Company India" = "Veridian Collective | Brand &amp; Digital Experience Studio"
  "Amberstone Consulting - Precision Operations Consulting Experts" = "Veridian Collective - Brand, Design & Digital Studio"
  "Amberstone Consulting is a professional steel detailing company in India providing structural steel detailing, connection detailing, fabrication drawings, and BIM solutions for construction projects." = "Veridian Collective is a brand and digital experience studio helping growth-stage companies with strategy, design, content, and custom web products."
  "steel detailing services India, structural steel detailing, fabrication drawings, Tekla detailing services, steel shop drawings, BIM steel detailing, Amberstone Steel" = "brand studio, UX design, web development, content marketing, digital agency, product design, San Francisco"
  "We provide accurate and reliable steel detailing, shop drawings, and BIM solutions for construction and fabrication industries." = "We craft distinctive brands, intuitive digital products, and campaigns that turn attention into lasting customer relationships."
  "Amberstone Consulting" = "Veridian Collective"
  "About Amberstone" = "About Veridian"
  "hello@amberstoneconsulting.com" = "studio@veridiancollective.com"
  "careers@amberstoneconsulting.com" = "careers@veridiancollective.com"
  "https://www.amberstoneconsulting.com" = "https://www.veridiancollective.com"
  "assets/img/bluegreed-logo.png" = "assets/img/logo.svg"
  "assets/img/favicon.png" = "assets/img/favicon.svg"
  "assets/img/logo.png" = "assets/img/logo.svg"
  "+91 7666092370, +91 9960147661" = "+1 (415) 555-0198"
  "(+91) 7666092370" = "+1 (415) 555-0198"
  "(+91) 9960147661" = "+1 (415) 555-0199"
  "tel:+917666092370" = "tel:+14155550198"
  "tel:+919960147661" = "tel:+14155550199"
  "Suite 301, Horizon Business Park, Mahalaxmi Pride, Nashik 422010, India" = "220 Market Street, Suite 400, San Francisco, CA 94105, USA"
  "family=Fredoka:wght@400;500;600;700&amp;family=DM+Sans:wght@400" = "family=Plus+Jakarta+Sans:wght@400;500;600;700&amp;family=Source+Serif+4:opsz,wght@8..60,400;8..60,600"
  "Strategy &amp; Business Design" = "Brand Strategy &amp; Identity"
  "Strategy & Business Design" = "Brand Strategy & Identity"
  "Operations &amp; Process Consulting" = "UX &amp; Product Design"
  "Operations & Process Consulting" = "UX & Product Design"
  "Financial Planning &amp; Cost Optimization" = "Content &amp; Campaign Studio"
  "Financial Planning & Cost Optimization" = "Content & Campaign Studio"
  "Digital Transformation &amp; Data Strategy" = "Web &amp; Platform Development"
  "Digital Transformation & Data Strategy" = "Web & Platform Development"
  "Risk &amp; Compliance Advisory" = "SEO &amp; Growth Marketing"
  "Risk & Compliance Advisory" = "SEO & Growth Marketing"
  "Custom Advisory Solutions" = "Creative Retainer Programs"
  "Operations Consulting" = "UX & Product Design"
  "Custom Solutions" = "Creative Retainers"
  "Get Quote" = "Start a Project"
  "Get a Quote" = "Start a Project"
  "Contact Amberstone Consulting" = "Contact Veridian Collective"
  "Amberstone Team" = "Veridian Studio Team"
  "#4a3728" = "#0f172a"
  "#b5651d" = "#0d9488"
  "#8a5a2b" = "#0f766e"
  "#c9852f" = "#14b8a6"
  "#d9a441" = "#7c3aed"
  "#e8b975" = "#2dd4bf"
  "#f3e6d3" = "#ccfbf1"
  "#efd9b8" = "#99f6e4"
  "rgba(14,49,104)" = "rgba(15,23,42,0.88)"
  "Welcome to Amberstone" = "Welcome to Veridian"
  "AMBERSTONE" = "VERIDIAN"
  "CONSULTING" = "COLLECTIVE"
  "STRATEGIC THINKING. <span>MEASURABLE GROWTH.</span>" = "BOLD IDEAS. <span>BEAUTIFUL EXECUTION.</span>"
  "Precision-driven steel detailing solutions for modern construction." = "Full-funnel creative and digital solutions for modern brands."
  "Insight-driven consulting solutions for ambitious modern businesses." = "Studio-crafted solutions for brands ready to stand out and scale."
  "Digital Transformation" = "Web & Platform Development"
  "Amberstone Consulting provides strategic advisory, financial planning," = "Veridian Collective partners with marketing and product leaders on brand systems,"
}

$imageReplacements = [ordered]@{
  "assets/img/slider-img/1.jpg" = "https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=1920&q=80"
  "assets/img/slider-img/2.jpg" = "https://images.unsplash.com/photo-1557804506-669a67965ba0?auto=format&fit=crop&w=1920&q=80"
  "assets/img/slider-img/3.jpg" = "https://images.unsplash.com/photo-1600880292203-757bb62b4baf?auto=format&fit=crop&w=1920&q=80"
  "assets/img/about-us.jpg" = "https://images.unsplash.com/photo-1522071820081-009f0129c71c?auto=format&fit=crop&w=900&q=80"
  "assets/img/banner-img.jpg" = "https://images.unsplash.com/photo-1497366216548-37526070297c?auto=format&fit=crop&w=1920&q=80"
  "assets/img/bg/bluegreed-steel-detailing-in-nashik.jpg" = "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=1920&q=80"
  "assets/img/contact-bluegrid.jpg" = "https://images.unsplash.com/photo-1423666639041-f5600c06836f?auto=format&fit=crop&w=900&q=80"
  "assets/img/services/1.jpg" = "https://images.unsplash.com/photo-1558655146-d09347e92766?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/2.jpg" = "https://images.unsplash.com/photo-1586717791821-3f44a563fa4c?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/3.jpg" = "https://images.unsplash.com/photo-1432888622747-4eb9a8fbf4c7?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/4.jpg" = "https://images.unsplash.com/photo-1460925895917-afdab827c52f?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/5.jpg" = "https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=600&q=80"
  "assets/img/services/6.jpg" = "https://images.unsplash.com/photo-1553877522-43269d4ea984?auto=format&fit=crop&w=600&q=80"
  "assets/img/service-img/1.jpg" = "https://images.unsplash.com/photo-1561070791-2526d30994b5?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/2.jpg" = "https://images.unsplash.com/photo-1581291518633-83b4eb05086b?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/3.jpg" = "https://images.unsplash.com/photo-1611162617474-5b21e939e113?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/4.jpg" = "https://images.unsplash.com/photo-1498050108023-c5249f4df085?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/5.jpg" = "https://images.unsplash.com/photo-1551288049-bebda4e38f71?auto=format&fit=crop&w=900&q=80"
  "assets/img/service-img/6.jpg" = "https://images.unsplash.com/photo-1552664730-d307ca884978?auto=format&fit=crop&w=900&q=80"
  "assets/img/about/about-2-1.jpg" = "https://images.unsplash.com/photo-1600880292089-90a7e086ee0c?auto=format&fit=crop&w=800&q=80"
  "assets/img/about/about-2-2.jpg" = "https://images.unsplash.com/photo-1573164713714-d95e436ab8d6?auto=format&fit=crop&w=800&q=80"
  "assets/img/about/about-bg-1-1.jpg" = "https://images.unsplash.com/photo-1556761175-5973dc0f32e7?auto=format&fit=crop&w=1920&q=80"
  "assets/img/faq/faq-1-1.jpg" = "https://images.unsplash.com/photo-1522202176988-66273c2fd55f?auto=format&fit=crop&w=800&q=80"
  "assets/img/faq/faq-1-2.jpg" = "https://images.unsplash.com/photo-1517245386807-bb43d82acebf?auto=format&fit=crop&w=800&q=80"
  "assets/img/blog/blog-img-1-1.jpg" = "https://images.unsplash.com/photo-1555949963-aa79dcee981c?auto=format&fit=crop&w=800&q=80"
  "assets/img/blog/blog-img-1-2.jpg" = "https://images.unsplash.com/photo-1551434678-e076c223a692?auto=format&fit=crop&w=800&q=80"
  "assets/img/blog/blog-img-1-3.jpg" = "https://images.unsplash.com/photo-1504384308090-c894fdcc538d?auto=format&fit=crop&w=800&q=80"
}

foreach ($file in $htmlFiles) {
  $content = Get-Content -Path $file.FullName -Raw -Encoding UTF8
  foreach ($key in $textReplacements.Keys) {
    $content = $content.Replace($key, $textReplacements[$key])
  }
  foreach ($key in $imageReplacements.Keys) {
    $content = $content.Replace($key, $imageReplacements[$key])
  }
  Set-Content -Path $file.FullName -Value $content -Encoding UTF8 -NoNewline
}

Write-Host "Rebrand applied to $($htmlFiles.Count) HTML files in $root"
