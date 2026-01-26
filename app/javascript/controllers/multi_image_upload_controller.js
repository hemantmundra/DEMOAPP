import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "placeholder", "previewContainer", "previewGrid", "fileCount"]

  connect() {
    this.updateUI()
  }

  selectFiles(event) {
    // Don't trigger if clicking on buttons, links, or form elements
    if (event.target.closest('button, a, input[type="submit"], [data-action*="clearFiles"]')) {
      return
    }
    // Only trigger if clicking on the placeholder or upload area itself
    if (event.target === this.placeholderTarget || this.placeholderTarget.contains(event.target)) {
      this.inputTarget.click()
    }
  }

  handleFileSelect(event) {
    const files = event.target.files
    if (files.length > 0) {
      this.showPreviews(files)
    }
  }

  handleDrop(event) {
    event.preventDefault()
    this.element.classList.remove("border-indigo-500", "bg-indigo-50")
    
    const files = event.dataTransfer.files
    if (files.length > 0) {
      // Filter only valid image types
      const validFiles = Array.from(files).filter(file => this.isValidImageType(file))
      if (validFiles.length > 0) {
        const dataTransfer = new DataTransfer()
        validFiles.forEach(file => dataTransfer.items.add(file))
        this.inputTarget.files = dataTransfer.files
        this.showPreviews(dataTransfer.files)
      }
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

  showPreviews(files) {
    // Clear existing previews
    this.previewGridTarget.innerHTML = ""
    
    // Show preview container, hide placeholder
    this.previewContainerTarget.classList.remove("hidden")
    this.placeholderTarget.classList.add("hidden")
    
    // Update file count
    this.fileCountTarget.textContent = `${files.length} image${files.length > 1 ? 's' : ''} selected`
    
    // Create preview for each file
    Array.from(files).forEach((file, index) => {
      const reader = new FileReader()
      reader.onload = (e) => {
        const previewDiv = document.createElement("div")
        previewDiv.className = "relative aspect-square"
        previewDiv.innerHTML = `
          <img src="${e.target.result}" class="w-full h-full object-cover rounded-lg border border-gray-200" alt="Preview ${index + 1}">
          <span class="absolute bottom-1 right-1 bg-black/60 text-white text-xs px-1.5 py-0.5 rounded">${index + 1}</span>
        `
        this.previewGridTarget.appendChild(previewDiv)
      }
      reader.readAsDataURL(file)
    })
  }

  clearFiles(event) {
    event.preventDefault()
    event.stopPropagation()
    
    // Clear input
    this.inputTarget.value = ""
    
    // Clear previews
    this.previewGridTarget.innerHTML = ""
    
    // Hide preview container, show placeholder
    this.previewContainerTarget.classList.add("hidden")
    this.placeholderTarget.classList.remove("hidden")
  }

  isValidImageType(file) {
    const validTypes = ["image/jpeg", "image/png", "image/gif", "image/webp"]
    return validTypes.includes(file.type)
  }

  updateUI() {
    if (this.inputTarget.files && this.inputTarget.files.length > 0) {
      this.showPreviews(this.inputTarget.files)
    }
  }
}
