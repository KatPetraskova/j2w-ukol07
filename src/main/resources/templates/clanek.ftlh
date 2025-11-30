[#ftl]
<!DOCTYPE html>
<html lang="cs">
<head>
    <meta charset="UTF-8">
    <title>${post.title} — Můj blog</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
<div class="page">
    <a class="back" href="/">&larr; Zpět na přehled</a>

    <article class="article">
        <h1 class="title">${post.title}</h1>
        <div style="display:flex;gap:12px;align-items:center;margin-bottom:12px;">
            <div class="author">${post.author}</div>
            <div class="published">Datum zveřejnění: ${post.published?string("yyyy-MM-dd")!""}</div>
        </div>
        <div class="perex">${post.perex?no_esc}</div>
        <div class="body">${post.body?no_esc}</div>
    </article>
</div>
</body>
</html>
