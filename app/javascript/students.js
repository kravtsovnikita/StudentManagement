document.addEventListener("DOMContentLoaded", function () {
  var studentForm = document.getElementById("studentForm");
  if (studentForm) {
    studentForm.addEventListener("submit", function (event) {
      var fullNameInput = document.getElementById("full_name");
      var fullNameError = document.getElementById("full_name_error");
      var fullNamePattern = /^[А-Яа-яЁё\s\-]+$/;

      if (!fullNamePattern.test(fullNameInput.value)) {
        event.preventDefault();
        fullNameError.style.display = "inline";
      } else {
        fullNameError.style.display = "none";
      }
    });
  }
});
