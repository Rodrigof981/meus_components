$(document).ready(function () {
  // Inicializa o Owl Carousel
  $(".custom-carousel").owlCarousel({
    autoWidth: true,
    loop: false,
    dots: false,
  });

  // Controle do clique para alternar active
  $(".custom-carousel .item").click(function () {
    $(".custom-carousel .item").not($(this)).removeClass("active");
    $(this).toggleClass("active");
  });

  // Evento de submit do formulário do modal
  $("#imageForm").on("submit", function (e) {
    e.preventDefault();

    const fileInput = document.getElementById("imageInput");
    const title = $("#titleInput").val();
    const description = $("#descriptionInput").val();

    if (fileInput.files && fileInput.files[0]) {
      const reader = new FileReader();

      reader.onload = function (e) {
        const imageUrl = e.target.result;

        // Cria novo item
        const newItem = $(`
          <div class="item" style="background-image: url('${imageUrl}')">
            <div class="item-desc">
              <h3>${title}</h3>
              <p>${description}</p>
            </div>
          </div>
        `);

        // Índice do botão “+”
        const addButtonIndex = $(".custom-carousel .botao").parent().index();

        // Insere antes do botão
        $(".custom-carousel")
          .trigger("add.owl.carousel", [newItem, addButtonIndex])
          .trigger("refresh.owl.carousel");

        // Fecha o modal
        const modalElement = document.getElementById("addImageModal");
        const modal = bootstrap.Modal.getInstance(modalElement);
        modal.hide();

        // Limpa o formulário
        $("#imageForm")[0].reset();

        // Atualiza clique para o novo item
        newItem.click(function () {
          $(".custom-carousel .item").not(newItem).removeClass("active");
          newItem.toggleClass("active");
        });
      };

      reader.readAsDataURL(fileInput.files[0]);
    }
  });
});
