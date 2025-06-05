const inputFiles = [
  { id: "Rg", label: "Registro Geral (RG)" },
  { id: "Cpf", label: "Cadastro de Pessoa Física (CPF)" },
  { id: "Cr", label: "Comprovante de residência" },
  { id: "Cnh", label: "Carteira Nacional de Habilitação (CNH)" },
  { id: "Ca", label: "Contrato assinado" },
];

function renderInputs() {
  const inputFileContainer = document.getElementById("inputFileContainer");
  inputFiles.forEach((file) => {
    const row = document.createElement("div");
    row.className = "justify-content-start row";
    row.id = `inputFileRow${file.id}`;

    const header = document.createElement("div");
    header.className = "d-flex flex-nowrap mb-2 mx-0"

    const icon = document.createElement("img");
    icon.className = "icon me-1";
    icon.id = "icon";
    icon.src = "img/icon-file-lines.png";
    header.appendChild(icon);

    const title = document.createElement("h4");
    title.innerHTML = `${file.label}`;

    header.appendChild(title);
    row.appendChild(header);

    const inputGroup = document.createElement("div");
    inputGroup.className = "input-group";

    const label = document.createElement("label");
    label.className = "btn btn-dark rounded";
    label.id = `inputFileLabel${file.id}`;
    label.setAttribute("for", `inputFile${file.id}`);
    label.textContent = "Escolher arquivo";
    inputGroup.appendChild(label);

    const input = document.createElement("input");
    input.type = "file";
    input.className = "form-control d-none";
    input.id = `inputFile${file.id}`;
    inputGroup.appendChild(input);

    const span = document.createElement("span");
    span.id = `verifyInputFile${file.id}`;
    span.className = "form-control border-0 border-start-0";
    span.textContent = "Nenhum arquivo escolhido";

    row.appendChild(inputGroup);
    row.appendChild(span);

    inputFileContainer.appendChild(row);
  });

  const submitButtonContainer = document.getElementById(
    "submitButtonContainer"
  );
  submitButtonContainer.innerHTML = "";

  const button = document.createElement("button");
  button.className = "btn rounded-3 fs-4";
  button.type = "button";
  button.id = "submitButton";
  button.innerHTML = "<strong>Salvar</strong>";

  submitButtonContainer.appendChild(button);
}

function setupFileInput(inputId, labelId, verifyId) {
  const fileInput = document.getElementById(inputId);
  const fileLabel = document.getElementById(labelId);
  const verifySpan = document.getElementById(verifyId);

  if (fileInput && fileLabel && verifySpan) {
    fileInput.addEventListener("change", function () {
      let fileName = this.files[0]
        ? this.files[0].name : "Nenhum arquivo escolhido";
      fileLabel.textContent = fileName;
      if (fileName !== "Nenhum arquivo escolhido") {
        verifySpan.classList.add("d-none");
      } else {
        verifySpan.textContent = "Nenhum arquivo escolhido";
        verifySpan.classList.remove("d-none");
      }
    });
  } else {
    console.error(
      `Elementos com IDs ${inputId}, ${labelId} ou ${verifyId} não encontrados.`
    );
  }
}

renderInputs();

inputFiles.forEach((inputFile) => {
  setupFileInput(
    `inputFile${inputFile.id}`,
    `inputFileLabel${inputFile.id}`,
    `verifyInputFile${inputFile.id}`
  );
});
