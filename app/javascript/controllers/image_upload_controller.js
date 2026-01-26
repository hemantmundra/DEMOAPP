import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "preview", "previewContainer", "placeholder", "filename", "removeBtn"]

  connect() {
    this.updateUI()
  }

  selectFile(event) {
    // Don't trigger if clicking on the remove button
    if (event.target.closest('[data-action*="removeFile"]')) {
      return
    }
    this.inputTarget.click()
  }

  handleFileSelect(event) {
    const file = event.target.files[0]
    if (file) {
      this.showPreview(file)
    }
  }

  handleDrop(event) {
    event.preventDefault()
    this.element.classList.remove("border-indigo-500", "bg-indigo-50")
    
    const file = event.dataTransfer.files[0]
    if (file && this.isValidImageType(file)) {
      const dataTransfer = new DataTransfer()
      dataTransfer.items.add(file)
      this.inputTarget.files = dataTransfer.files
      this.showPreview(file)
    }
  }

  handleDragOver(event) {
    event.preventDefault()
    this.element.classList.add("border-indigo-500", "bg-indigo-50")
  }

  handleDragLeave(event) {
    event.preventDefault()
    this.element.classList.remove("border-indigo-500", "bg-indigo-50")
  }

  showPreview(file) {
    const reader = new FileReader()
    reader.onload = (e) => {
      // Set preview image
      this.previewTarget.src = e.target.result
      
      // Show preview container, hide placeholder
      if (this.hasPreviewContainerTarget) {
        this.previewContainerTarget.classList.remove("hidden")
      }
      this.placeholderTarget.classList.add("hidden")
      
      // Set filename
      if (this.hasFilenameTarget) {
        this.filenameTarget.textContent = this.truncateFilename(file.name, 30)
      }
    }
    reader.readAsDataURL(file)
  }

  removeFile(event) {
    event.preventDefault()
    event.stopPropagation()
    
    // Clear input
    this.inputTarget.value = ""
    
    // Hide preview container, show placeholder
    if (this.hasPreviewContainerTarget) {
      this.previewContainerTarget.classList.add("hidden")
    }
    this.placeholderTarget.classList.remove("hidden")
  }

  isValidImageType(file) {
    const validTypes = ["image/jpeg", "image/png", "image/gif", "image/webp"]
    return validTypes.includes(file.type)
  }

  truncateFilename(filename, maxLength) {
    if (filename.length <= maxLength) return filename
    const ext = filename.split('.').pop()
    const name = filename.slice(0, -(ext.length + 1))
    const truncatedName = name.slice(0, maxLength - ext.length - 4) + '...'
    return `${truncatedName}.${ext}`
  }

  updateUI() {
    if (this.inputTarget.files && this.inputTarget.files[0]) {
      this.showPreview(this.inputTarget.files[0])
    }
  }
}
