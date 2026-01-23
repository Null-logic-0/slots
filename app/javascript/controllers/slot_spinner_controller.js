import {Controller} from "@hotwired/stimulus"


export default class extends Controller {
	static targets = ["strip"]
	static values = {
		number: String,
		spinning: Boolean
	}

	connect() {
		this.symbolHeight = 128;

		this.spinSound = new Audio("/audio/slot.mp3")
		this.spinSound.volume = 0.5

		this.symbolMap = {
			"seven": 0,
			"cherries": 1,
			"ruby": 2
		};

		requestAnimationFrame(() => {
			this.spin()

		})


	}

	spin() {
		const targetIndex = this.symbolMap[this.numberValue] || 0;

		const loopCount = 4;
		const totalSymbolsPerSet = 3;
		const finalPositionIndex = (loopCount * totalSymbolsPerSet) + targetIndex;
		const offset = finalPositionIndex * this.symbolHeight;

		this.stripTarget.style.transition = "none";
		this.stripTarget.style.transform = "translateY(0)";

		this.stripTarget.offsetHeight;

		this.playSound()


		this.stripTarget.style.transition =
			"transform 2s cubic-bezier(0.25, 0.1, 0.25, 1), filter 0.5s";
		this.stripTarget.style.filter = "blur(2px)";
		this.stripTarget.style.transform = `translateY(-${offset}px)`;

		setTimeout(() => {
			this.stripTarget.style.filter = "blur(0)";
		}, 1500);

		setTimeout(() => {
			this.stopSound()
			this.showJackpotFlash()
		}, 2000)
	}

	showJackpotFlash() {
		const flashDiv = document.getElementById("jackpot_flash");
		const audio = document.getElementById("jackpot_audio");

		if (flashDiv && flashDiv.innerHTML.trim() !== "") {
			if (audio) {
				audio.currentTime = 0;
				audio.play();
			}

			flashDiv.style.opacity = 1;


		}
	}


	playSound() {
		this.spinSound.currentTime = 0;

		const playPromise = this.spinSound.play();

		if (playPromise !== undefined) {
			playPromise.catch(error => {
				console.log("Audio autoplay blocked by browser:", error);
			});
		}
	}


	stopSound() {
		this.spinSound.pause()
		this.spinSound.currentTime = 0
	}

	disconnect() {
		this.stopSound();
	}


}
