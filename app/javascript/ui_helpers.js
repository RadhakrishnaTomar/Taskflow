$(document).ready(function () {
  // Auto-dismiss flash alerts after 4 seconds
  setTimeout(function () {
    $('.auto-dismiss-alert').fadeOut(300, function () {
      $(this).remove();
    });
  }, 4000);
});