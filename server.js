var express = require("express");
var app = express();

// Set the Server Port
var PORT  = process.env.PORT || 8080;

// Start the server
var server = app.listen(PORT, function() {
  console.log('Listening at http://localhost:' + PORT);
});

// First route: just a message
app.get('/', function (req, res) {
  res.send('Our Server is Up and Running!');
});

// Second route: show today’s date
app.get('/date', function (req, res) {
  const utcDate = new Date();
  const month = utcDate.getMonth() + 1;
  const day = utcDate.getDate();
  const year = utcDate.getFullYear();
  res.send(`${month}-${day}-${year}`);
});
