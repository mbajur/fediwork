import {Controller} from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["frame"]

  connect() {
    this.prepopulateValue = null
  }

  open(e) {
    this.frameTarget.src = e.detail.url
  }
}
