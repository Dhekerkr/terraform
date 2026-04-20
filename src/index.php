<?php
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);

require 'db-config.php';

function getArticles(PDO $PDO)
{
  $sql = "SELECT * FROM articles ORDER BY id DESC";
  $result = $PDO->query($sql);
  $articles = $result->fetchAll(PDO::FETCH_ASSOC);
  $result->closeCursor();
  return $articles;
}
?>
<!doctype html>
<html lang="fr">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Application Articles</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.0.0/css/bootstrap.min.css">
</head>
<body>
  <nav class="navbar navbar-expand-md navbar-dark bg-dark mb-4">
    <a class="navbar-brand" href="#">Articles App</a>
  </nav>

  <main role="main" class="container">
    <h1 class="mt-5">Articles (machine <?= gethostname() ?>)</h1>
    <hr>

    <h2 class="mt-5 mb-3">Nouvel article</h2>

    <form action="validation.php" method="post">
      <div class="form-group">
        <label for="title">Titre *</label>
        <input type="text" class="form-control" id="title" name="title" required>
      </div>

      <div class="form-group">
        <label for="author">Auteur *</label>
        <input type="text" class="form-control" id="author" name="author" required>
      </div>

      <div class="form-group">
        <label for="content">Contenu *</label>
        <textarea class="form-control" id="content" name="content" rows="3" required></textarea>
      </div>

      <button type="submit" class="btn btn-primary">Envoyer</button>
    </form>

    <hr>
    <h2 class="mt-5 mb-5">Liste des articles</h2>

    <?php
    try {
      $PDO = new PDO(DB_DSN, DB_USER, DB_PASS, $options);
      $articles = getArticles($PDO);

      foreach ($articles as $article) {
        $articleTime = date("d/m/y H:i", strtotime($article["date"]));
        ?>
        <div class="card mt-5">
          <div class="card-header">
            <h2 class="h3"><?= htmlspecialchars($article["title"]) ?></h2>
            <small class="text-muted font-italic"><?= $articleTime ?></small>
          </div>
          <div class="card-body">
            <p class="card-text"><?= nl2br(htmlspecialchars($article["content"])) ?></p>
            <footer class="blockquote-footer"><?= htmlspecialchars($article["author"]) ?></footer>
          </div>
        </div>
        <?php
      }
    } catch (PDOException $pe) {
      echo 'ERREUR : ' . $pe->getMessage();
    }
    ?>
  </main>
</body>
</html>
